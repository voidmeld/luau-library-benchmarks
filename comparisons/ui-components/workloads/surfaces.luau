--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
type Node = S.Node
export type Toast = { id: number, message: string, slot: Node?, fade: Node?, slide: Node?, remaining: number }
export type Sector = { label: string, angle: number, x: number, y: number, width: number, height: number }
local TOAST = table.freeze { margin = 8, gap = 8, z = 70, visible = 3, queue = 8 }
local RADIAL = table.freeze {
	ring = 96,
	clearance = 40,
	floor = 24,
	gap = 2,
	label = 40,
	hub = 32,
	target = 44,
}
local TAB_BAR, TAB_GAP, TAB_INDICATOR = 44, 8, 2
local NAV_BAR = 44

local function labels(world: Types.World, prefix: string): string
	local rows: { string } = {}
	for _, node in world.target:GetDescendants() do
		if node:IsA "TextLabel" and type(node.Text) == "string" and string.sub(node.Text, 1, #prefix) == prefix then
			table.insert(rows, node.Text)
		end
	end
	table.sort(rows)
	return table.concat(rows, "\n")
end

local function shown(world: Types.World, node: Node): boolean
	local at: Node? = node
	while at ~= nil and at ~= world.target do
		if at:IsA "GuiObject" and at.Visible == false then return false end
		if at:IsA "LayerCollector" and at.Enabled == false then return false end
		local parent = at.Parent
		at = if parent then world.node(parent) else nil
	end
	return at ~= nil
end

local function facts(world: Types.World, label: string, node: Node?): string
	if node == nil then return label .. ": absent" end
	local rows = { label .. ":", if shown(world, node) then "shown" else "hidden" }
	if node:IsA "TextLabel" or node:IsA "TextButton" then
		local text = tostring(node.Text)
		table.insert(rows, "text=" .. text)
		if text ~= "" then
			table.insert(rows, "ink=" .. S.rgb(world, node:GetStyled "TextColor3"))
			table.insert(rows, "size=" .. S.number(node:GetStyled "TextSize", 1))
			table.insert(rows, "font=" .. tostring(node:GetStyled "FontFace"))
			table.insert(rows, "align=" .. tostring(node:GetStyled "TextXAlignment"))
		end
	end
	if node:IsA "GuiObject" then
		local transparency = node:GetStyled "BackgroundTransparency"
		table.insert(rows, "bgAlpha=" .. S.number(transparency, 3))
		if type(transparency) == "number" and transparency < 1 then
			table.insert(rows, "bg=" .. S.rgb(world, node:GetStyled "BackgroundColor3"))
		end
	end
	if world.layout and node:IsA "GuiBase2d" then
		local at, size = S.vector2(world, node.AbsolutePosition), S.vector2(world, node.AbsoluteSize)
		table.insert(
			rows,
			`at={S.rounded(at.X, 0)},{S.rounded(at.Y, 0)} extent={S.rounded(size.X, 0)}x{S.rounded(size.Y, 0)}`
		)
	end
	return table.concat(rows, " ")
end

local function child(world: Types.World, parent: Node?, name: string, recursive: boolean?): Node?
	if parent == nil then return nil end
	local found = parent:FindFirstChild(name, recursive)
	return if found then world.node(found) else nil
end

local function inside(node: Node?, root: Node): boolean
	return node ~= nil and (node == root or node:IsDescendantOf(root))
end

local function selecting(world: Types.World): boolean
	local input, gui = world.inputService, world.guiService
	if input == nil then return false end
	local Enum = world.types.Enum
	local preferred = input.PreferredInput
	if preferred == Enum.PreferredInput.Touch then return false end
	if preferred == Enum.PreferredInput.Gamepad then return true end
	local last = (input.GetLastInputType :: (Node) -> unknown)(input)
	return gui ~= nil
		and gui.SelectedObject ~= nil
		and (last == Enum.UserInputType.Keyboard or string.find(tostring(last), "Gamepad", 1, true) ~= nil)
end

local function firstSelectable(world: Types.World, node: Node): Node?
	if node:IsA "GuiObject" then
		if node.Visible == false or node.Interactable == false then return nil end
		if node.Selectable == true then return node end
	end
	for _, item in node:GetChildren() do
		local found = firstSelectable(world, world.node(item))
		if found then return found end
	end
	return nil
end

local function glyph(world: Types.World, parent: Node, strokes: { { { number } } })
	local UDim2 = world.types.UDim2
	local icon = S.create(world, "ImageLabel", "LeadingIcon", parent, {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(20, 20),
	})
	icon:AddTag "pl-icon"
	for _, points in strokes do
		local stroke = S.create(world, "Path2D", "Stroke", icon)
		stroke.Thickness = 20 / 12
		stroke.Closed = false
		stroke:AddTag "pl-icon-stroke"
		local controls: { unknown } = {}
		for _, point in points do
			table.insert(
				controls,
				world.types.Path2DControlPoint.new(UDim2.fromScale(point[1], point[2]), UDim2.new(), UDim2.new())
			)
		end
		local path = (stroke :: unknown) :: S.Path
		path:SetControlPoints(controls)
	end
	return icon
end

local function iconRules(world: Types.World, sheet: Node)
	Theme.rule(world, sheet, ".pl-icon", { ImageColor3 = Theme.token "content", BackgroundTransparency = 1 })
	Theme.rule(world, sheet, ".pl-icon-stroke", { Color3 = Theme.token "content" })
end

local function labelBounds(sector: Sector, inner: number, outer: number, span: number, height: number): (number, number)
	local innerSquared, outerSquared = inner * inner, outer * outer
	local sine, cosine = math.sin(math.rad(sector.angle)), math.cos(math.rad(sector.angle))
	local halfAngle = span / 2 - 2
	local threshold = math.cos(math.rad(halfAngle))
	local thresholdSquared = threshold * threshold
	local function cornerFits(x: number, y: number): boolean
		local radiusSquared = x * x + y * y
		if radiusSquared > outerSquared or halfAngle < 0 then return false end
		local projection = x * sine - y * cosine
		if threshold >= 0 then
			return projection >= 0 and projection * projection >= radiusSquared * thresholdSquared
		end
		return projection >= 0 or projection * projection <= radiusSquared * thresholdSquared
	end
	local function fits(width: number, tall: number): boolean
		local hx, hy = width / 2 + 3, tall / 2 + 3
		local nearX, nearY = math.max(0, math.abs(sector.x) - hx), math.max(0, math.abs(sector.y) - hy)
		if nearX * nearX + nearY * nearY < innerSquared then return false end
		return cornerFits(sector.x - hx, sector.y - hy)
			and cornerFits(sector.x - hx, sector.y + hy)
			and cornerFits(sector.x + hx, sector.y - hy)
			and cornerFits(sector.x + hx, sector.y + hy)
	end
	if not fits(height, height) then
		local low, high = 0, height
		for _ = 1, 14 do
			local middle = (low + high) / 2
			if fits(middle, middle) then
				low = middle
			else
				high = middle
			end
		end
		height = low
	end
	local low, high = 0, math.min(160, outer * 2)
	for _ = 1, 14 do
		local middle = (low + high) / 2
		if fits(middle, height) then
			low = middle
		else
			high = middle
		end
	end
	return low, height
end

local function sectorsFor(labels: { string }, inner: number, outer: number): { Sector }
	local radius = (inner + outer) / 2
	local sectors: { Sector } = {}
	for index, label in labels do
		local angle = (index - 1) * 90
		local sector: Sector = {
			label = label,
			angle = angle,
			x = math.sin(math.rad(angle)) * radius,
			y = -math.cos(math.rad(angle)) * radius,
			width = 0,
			height = 0,
		}
		sector.width, sector.height = labelBounds(sector, inner, outer, 90, RADIAL.label)
		table.insert(sectors, sector)
	end
	return sectors
end

local function ringStep(sectors: { Sector }, current: number?, dx: number, dy: number): (number?, boolean)
	local function aligned(x: number, y: number): number
		local length = math.sqrt(x * x + y * y)
		return if length > 0 then (x * dx + y * dy) / length else -1
	end
	local best, chosen = 0, nil
	if current == nil then
		for index, sector in sectors do
			local score = aligned(sector.x, sector.y)
			if score > best then
				best, chosen = score, index
			end
		end
		return chosen, false
	end
	local here = sectors[current]
	if aligned(-here.x, -here.y) >= math.cos(math.rad(45)) then return nil, true end
	for _, step in { -1, 1 } do
		local index = (current - 1 + step) % #sectors + 1
		local score = aligned(sectors[index].x - here.x, sectors[index].y - here.y)
		if score > best then
			best, chosen = score, index
		end
	end
	return chosen, false
end

local function path(value: unknown): S.Path return value :: S.Path end
return {
	TOAST = TOAST,
	RADIAL = RADIAL,
	TAB_BAR = TAB_BAR,
	TAB_GAP = TAB_GAP,
	TAB_INDICATOR = TAB_INDICATOR,
	NAV_BAR = NAV_BAR,
	labels = labels,
	shown = shown,
	facts = facts,
	child = child,
	inside = inside,
	selecting = selecting,
	firstSelectable = firstSelectable,
	glyph = glyph,
	iconRules = iconRules,
	sectorsFor = sectorsFor,
	ringStep = ringStep,
	path = path,
}
