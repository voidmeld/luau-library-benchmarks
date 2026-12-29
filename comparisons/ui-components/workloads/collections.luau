--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local Roblox = require "@verify/src/roblox"
type FieldEvents = {
	Focused: Roblox.Signal<>,
	FocusLost: Roblox.Signal<boolean, unknown>,
	IsFocused: (FieldEvents) -> boolean,
}
type Pressed = { KeyCode: unknown }
type LastInput = { GetLastInputType: (LastInput) -> unknown }
type Line = { y: number, x: number, text: string }
export type Pooled = { row: S.Node, label: S.Node, index: number }

local EDGE = 4
local GAP = 8
local SLOT = 44
local INVENTORY_SLOTS = 500
local ROW = 40
local OVERSCAN = 2
local CARD_CELL = 128
local ARTWORK = "rbxasset://textures/ui/GuiImagePlaceholder.png"

local TAGS = table.freeze {
	row = "pl-collection-row",
	cardText = "pl-card-text",
}

local function canvas(world: Types.World, name: string, offset: boolean): string
	local node = S.find(world, name)
	local size = S.vector2(world, node.AbsoluteCanvasSize)
	local text = `{name}: canvas={S.number(size.X, 0)}x{S.number(size.Y, 0)} bar={S.number(
		node:GetStyled "ScrollBarThickness",
		0
	)}`
	if offset then
		local at = S.vector2(world, node.CanvasPosition)
		text ..= ` offset={S.number(at.X, 0)},{S.number(at.Y, 0)}`
	end
	return text
end

local function lines(world: Types.World, root: Roblox.Instance): string
	local found: { Line } = {}
	for _, node in root:GetDescendants() do
		if node:IsA "TextLabel" and S.shown(world, node) then
			local text = tostring(node.Text)
			if text ~= "" then
				local at = S.vector2(world, node.AbsolutePosition)
				table.insert(found, { y = math.round(at.Y), x = math.round(at.X), text = text })
			end
		end
	end
	table.sort(found, function(left: Line, right: Line): boolean
		if left.y ~= right.y then return left.y < right.y end
		if left.x ~= right.x then return left.x < right.x end
		return left.text < right.text
	end)
	local rows: { string } = {}
	for _, line in found do
		table.insert(rows, `{line.y}:{line.text}`)
	end
	return table.concat(rows, "\n")
end

local function named(root: Roblox.Instance, pattern: string): { [string]: Roblox.Instance }
	local found: { [string]: Roblox.Instance } = {}
	for _, node in root:GetDescendants() do
		local name = tostring(node.Name)
		if string.match(name, pattern) then found[name] = node end
	end
	return found
end

local function label(world: Types.World, parent: S.Node, name: string, value: string, bound: boolean): S.Node
	local node = S.fill(world, S.text(world, nil, name, value))
	if bound then node.AutoLocalize = false end
	S.place(node, parent)
	return node
end

local function scrollView(world: Types.World, parent: S.Node, name: string, selectable: boolean): S.Node
	local node = S.create(world, "ScrollingFrame", name, parent, {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = world.types.UDim2.fromOffset(640, 480),
		CanvasSize = world.types.UDim2.new(),
		AutomaticCanvasSize = world.types.Enum.AutomaticSize.Y,
		ScrollingDirection = world.types.Enum.ScrollingDirection.Y,
		Selectable = selectable,
	})
	node.Active = true
	node.SelectionGroup = true
	S.create(world, "UIListLayout", "UIListLayout", node, {
		SortOrder = world.types.Enum.SortOrder.LayoutOrder,
		Padding = world.types.UDim.new(0, GAP),
	})
	return node
end

local function collection(world: Types.World, parent: S.Node, name: string, width: number, height: number): S.Node
	local node = S.create(world, "ScrollingFrame", name, parent, {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = world.types.UDim2.fromOffset(width, height),
		ScrollingDirection = world.types.Enum.ScrollingDirection.Y,
		Selectable = false,
	})
	node.ScrollBarThickness = 6
	node.SelectionGroup = true
	return node
end

local function cardRules(world: Types.World, sheet: S.Node)
	Theme.rule(world, sheet, `.{TAGS.cardText}::UIPadding, .{TAGS.cardText} > UIPadding`, {
		PaddingLeft = world.types.UDim.new(0, 0),
		PaddingRight = world.types.UDim.new(0, 0),
		PaddingTop = world.types.UDim.new(0, 0),
		PaddingBottom = world.types.UDim.new(0, Theme.card.inset),
	})
end

local function card(world: Types.World, parent: S.Node, name: string, title: string, caption: string?, image: string?)
	local root = S.stack(world, parent, name, false, { fill = true, surface = if image then nil else Theme.tags.panel })
	if image == nil then root:AddTag(TAGS.cardText) end
	local body = S.stack(
		world,
		root,
		"Body",
		false,
		{ fill = true, gap = Theme.card.gap, surface = if image then Theme.tags.panel else nil }
	)
	if image then
		body:AddTag(Theme.tags.flush)
		local artwork = S.create(world, "ImageLabel", "Artwork", body, {
			BackgroundTransparency = 1,
			Image = image,
			Size = world.types.UDim2.new(1, 0, 0, 100000),
		})
		artwork.ScaleType = world.types.Enum.ScaleType.Crop
		local aspect =
			S.create(world, "UIAspectRatioConstraint", "UIAspectRatioConstraint", artwork, { AspectRatio = 16 / 9 })
		aspect.AspectType = world.types.Enum.AspectType.FitWithinMaxSize
		aspect.DominantAxis = world.types.Enum.DominantAxis.Width
	end
	S.cardText(world, body, "Title", title, "label", if image then 0 else Theme.card.inset, 0)
	if caption then
		S.tag(S.cardText(world, body, "Caption", caption, "caption", 0, Theme.card.inset), Theme.tags.secondary)
	end
	local lift = S.create(world, "UIScale", "Lift", root)
	root.MouseEnter:Connect(
		function()
			S.animate(
				world,
				lift,
				Theme.motion.lift.seconds,
				Theme.motion.lift.ease,
				{ Scale = Theme.motion.lift.scale }
			)
		end
	)
	root.MouseLeave:Connect(
		function() S.animate(world, lift, Theme.motion.lift.seconds, Theme.motion.lift.ease, { Scale = 1 }) end
	)
	return root
end

local function cardFacts(world: Types.World, name: string): string
	local root = S.find(world, name)
	local body = root:FindFirstChild "Body"
	local rows = { S.facts(world, name .. ".Body", body) }
	for _, part in { "Artwork", "Title", "Caption" } do
		local found = if body then body:FindFirstChild(part) else nil
		if part ~= "Artwork" or (found ~= nil and S.shown(world, found)) then
			table.insert(rows, S.facts(world, `{name}.{part}`, found))
		end
	end
	return table.concat(rows, "\n")
end

local function gridNavigation(
	world: Types.World,
	screen: S.Node,
	root: S.Node,
	hits: { S.Node },
	columns: number
): () -> ()
	local gui = world.guiService
	if gui == nil then
		return function() end
	end
	local service = gui
	local Enum = world.types.Enum
	local indexOf: { [unknown]: number } = {}
	for index, hit in hits do
		indexOf[hit] = index
	end
	local function focused(): number? return indexOf[service.SelectedObject] end
	local count = #hits
	local extent = math.ceil(count / columns) * (SLOT + GAP) - GAP
	local function viewport(): (number, number)
		local _, height = S.window(world, root)
		local window = height - 2 * EDGE
		return math.max(0, S.vector2(world, root.CanvasPosition).Y - EDGE), window
	end
	local function reveal(index: number)
		local offset, window = viewport()
		local top = math.floor((index - 1) / columns) * (SLOT + GAP)
		local last = math.max(0, extent - window)
		local requested = if top < offset then top elseif top + SLOT > offset + window then top + SLOT - window else nil
		if requested then
			requested = math.clamp(requested, 0, last)
			root.CanvasPosition = world.types.Vector2.new(
				0,
				if requested <= 0 then 0 elseif requested >= last then last else requested + EDGE
			)
		end
	end
	local input = world.inputService
	local function keyed(): boolean
		if input == nil then return false end
		local last = ((input :: unknown) :: LastInput):GetLastInputType()
		return last == Enum.UserInputType.Keyboard or string.find(tostring(last), "Gamepad", 1, true) ~= nil
	end
	local function keep(hit: S.Node)
		local _, window = S.window(world, root)
		local height = S.vector2(world, hit.AbsoluteSize).Y
		local room = math.clamp((window - height) / 2, 0, height)
		local top = S.vector2(world, hit.AbsolutePosition).Y - S.vector2(world, root.AbsolutePosition).Y - room
		local span = height + 2 * room
		local shift = if top < 0 or span > window then top elseif top + span > window then top + span - window else 0
		if shift ~= 0 then
			local offset = S.vector2(world, root.CanvasPosition).Y
			local most = math.max(0, S.vector2(world, root.AbsoluteCanvasSize).Y - window)
			root.CanvasPosition = world.types.Vector2.new(0, math.clamp(offset + shift, 0, most))
		end
	end
	local function go(target: (number) -> number?)
		local index = focused()
		local landed = if index then target(index) else nil
		if landed and hits[landed] then service.SelectedObject = hits[landed] end
	end
	local function column(index: number): number return (index - 1) % columns end
	local function within(index: number, step: number): number?
		local landed = index + step
		return if landed >= 1 and landed <= count then landed else nil
	end
	local function paged(index: number, direction: number): number
		local _, window = viewport()
		local rows = direction * math.max(1, math.floor((window - SLOT) / (SLOT + GAP)))
		local landed = index + rows * columns
		while landed > count do
			landed -= columns
		end
		while landed < 1 do
			landed += columns
		end
		return landed
	end
	local contexts: { S.Node } = {}
	local function action(name: string, keys: { unknown }, target: (number) -> number?)
		table.insert(contexts, S.action(world, screen, name, 200, keys, function() go(target) end))
	end
	action(
		"CollectionLeft",
		{ Enum.KeyCode.Left, Enum.KeyCode.DPadLeft },
		function(index: number): number? return if column(index) > 0 then index - 1 else nil end
	)
	action(
		"CollectionRight",
		{ Enum.KeyCode.Right, Enum.KeyCode.DPadRight },
		function(index: number): number? return if column(index) < columns - 1 then within(index, 1) else nil end
	)
	action(
		"CollectionUp",
		{ Enum.KeyCode.Up, Enum.KeyCode.DPadUp },
		function(index: number): number? return within(index, -columns) end
	)
	action(
		"CollectionDown",
		{ Enum.KeyCode.Down, Enum.KeyCode.DPadDown },
		function(index: number): number? return within(index, columns) end
	)
	action("CollectionFirst", { Enum.KeyCode.Home }, function(): number? return 1 end)
	action("CollectionLast", { Enum.KeyCode.End }, function(): number? return count end)
	action(
		"CollectionPageDown",
		{ Enum.KeyCode.PageDown, Enum.KeyCode.ButtonR2 },
		function(index: number): number? return paged(index, 1) end
	)
	action(
		"CollectionPageUp",
		{ Enum.KeyCode.PageUp, Enum.KeyCode.ButtonL2 },
		function(index: number): number? return paged(index, -1) end
	)
	local function follow()
		local index = focused()
		local eligible = index ~= nil and not (input ~= nil and input:GetFocusedTextBox() ~= nil)
		for _, context in contexts do
			context.Enabled = eligible
		end
		if index then
			reveal(index)
			if keyed() then keep(hits[index]) end
		end
	end
	local connection = service:GetPropertyChangedSignal("SelectedObject"):Connect(follow)
	follow()
	return function() connection:Disconnect() end
end

local function field(value: unknown): FieldEvents return value :: FieldEvents end
local function keyCode(value: unknown): unknown return (value :: Pressed).KeyCode end
return {
	EDGE = EDGE,
	GAP = GAP,
	SLOT = SLOT,
	INVENTORY_SLOTS = INVENTORY_SLOTS,
	ROW = ROW,
	OVERSCAN = OVERSCAN,
	CARD_CELL = CARD_CELL,
	ARTWORK = ARTWORK,
	TAGS = TAGS,
	canvas = canvas,
	lines = lines,
	named = named,
	label = label,
	scrollView = scrollView,
	collection = collection,
	cardRules = cardRules,
	card = card,
	cardFacts = cardFacts,
	gridNavigation = gridNavigation,
	field = field,
	keyCode = keyCode,
}
