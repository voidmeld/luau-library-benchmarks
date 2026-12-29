--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local Roblox = require "@verify/src/roblox"
local Screens = require "./screens"
type Watch = { Disconnect: (Watch) -> () }
local DRAG = table.freeze {
	held = "pl-drag-held",
	tooltip = "pl-tooltip",
	accepted = "pl-drop-accepted",
	gap = 8,
	target = 44,
	width = 280,
	radius = 6,
	stroke = 0.4,
}

type DragMode = "armed" | "pointer"
type Point = { X: number, Y: number }
type DragSession = {
	id: number,
	mode: DragMode,
	ghost: S.Node,
	size: Point,
	origin: Point,
	position: Point?,
	target: S.Node?,
}
type Effective = "Touch" | "Gamepad" | "KeyboardAndMouse"

local function dragRules(world: Types.Engine, sheet: S.Node)
	local Enum = world.types.Enum
	Theme.rule(world, sheet, "." .. DRAG.held, { TextTransparency = 1 })
	Theme.rule(world, sheet, "." .. DRAG.tooltip, Theme.plate "surfaceStrong")
	Theme.rule(world, sheet, `.{DRAG.tooltip}::UICorner`, Theme.corner(world, DRAG.radius))
	Theme.rule(world, sheet, `.{DRAG.tooltip}::UIStroke`, {
		Color = Theme.token "hairline",
		Transparency = DRAG.stroke,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		BorderStrokePosition = Enum.BorderStrokePosition.Inner,
	})
	Theme.rule(world, sheet, "." .. DRAG.accepted, { Color = Theme.token "accent" })
end

return function(
	world: Types.World,
	screen: S.Node,
	sheet: S.Node,
	travels: Screens.Motions,
	ids: { number },
	destinations: { [number]: string },
	watchers: { Watch }
): Roblox.Connection?
	local escape: Roblox.Connection? = nil
	local Enum, UDim2, Vector2 = world.types.Enum, world.types.UDim2, world.types.Vector2
	dragRules(world, sheet)
	local transfer = S.stack(world, screen, "Transfer", false, { fill = true, gap = 8 })
	local gridA = S.grid(world, transfer, "GridA", 5)
	local gridB = S.grid(world, transfer, "GridB", 5)
	local tiles: { [number]: S.Node } = {}
	local detectors: { [number]: S.Node } = {}
	local origins: { [number]: Point } = {}
	local pointerPress: { [number]: boolean } = {}
	local returning: { [number]: () -> () } = {}
	local session: DragSession? = nil
	local panel: S.Node? = nil
	local label: S.Node? = nil
	local limit: S.Node? = nil
	local input = world.inputService
	local gui = world.guiService
	local function point(value: unknown): Point
		local vector = S.vector2(world, value)
		return { X = vector.X, Y = vector.Y }
	end
	local function effective(): Effective
		if input == nil then return "KeyboardAndMouse" end
		local preferred = input.PreferredInput
		if preferred == Enum.PreferredInput.Touch then
			return "Touch"
		elseif preferred == Enum.PreferredInput.Gamepad then
			return "Gamepad"
		elseif input.MouseEnabled == true then
			return "KeyboardAndMouse"
		elseif input.TouchEnabled == true then
			return "Touch"
		elseif input.GamepadEnabled == true then
			return "Gamepad"
		end
		return "KeyboardAndMouse"
	end
	local function pointing(): boolean
		if input == nil then return true end
		local last = Screens.last(input)
		return input.PreferredInput ~= Enum.PreferredInput.Gamepad
			and last ~= Enum.UserInputType.Keyboard
			and effective() ~= "Touch"
	end
	local drop: S.Node
	local outline: S.Node
	local cancel: S.Node
	local place: (DragSession) -> () = function(_current: DragSession) end
	local function statusPanel(): (S.Node, S.Node)
		local frame, text = panel, label
		if frame and text then return frame, text end
		local made = S.create(world, "Frame", "DragStatus", nil, {
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
		})
		made.ZIndex = 1001
		made:AddTag(DRAG.tooltip)
		S.padding(world, made, DRAG.gap, DRAG.gap)
		local written = S.create(world, "TextLabel", "DragStatusText", made, {
			Text = "Choose a destination",
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
		})
		written.TextWrapped = true
		written.ZIndex = 1002
		written:AddTag(Theme.tags.text)
		local bounds = S.vector2(world, screen.AbsoluteSize)
		limit = S.create(world, "UISizeConstraint", "UISizeConstraint", written, {
			MinSize = Vector2.zero,
		})
		assert(limit).MaxSize = Vector2.new(math.max(1, math.min(DRAG.width, bounds.X - 32)), math.huge)
		made.Parent = screen
		panel, label = made, written
		made:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			local current = session
			if current then place(current) end
		end)
		return made, written
	end
	place = function(current: DragSession)
		local frame = assert(panel)
		if not frame.Visible and current.mode ~= "armed" then return end
		local layer = S.vector2(world, screen.AbsolutePosition)
		local bounds = S.vector2(world, screen.AbsoluteSize)
		local size = S.vector2(world, frame.AbsoluteSize)
		local anchor = current.target
		local at: Point = current.position or (if anchor then point(anchor.AbsolutePosition) else current.origin)
		local x, y = at.X - layer.X, at.Y - layer.Y
		local gap = DRAG.gap
		if current.mode == "armed" then
			local extent = current.size
			local left, top = x + gap, y + gap
			if anchor then
				local corner, extentOf =
					S.vector2(world, anchor.AbsolutePosition), S.vector2(world, anchor.AbsoluteSize)
				local edgeX, edgeY = corner.X + extentOf.X - layer.X, corner.Y + extentOf.Y - layer.Y
				left = edgeX + gap
				top = y - extent.Y - size.Y - gap * 3
				if top < gap and edgeY + extent.Y + size.Y + gap * 3 <= bounds.Y then top = edgeY + gap end
			end
			local ghost = current.ghost
			ghost.AnchorPoint = Vector2.zero
			ghost.Position = UDim2.fromOffset(
				math.clamp(left, gap, math.max(gap, bounds.X - extent.X - gap)),
				math.clamp(top, gap, math.max(gap, bounds.Y - extent.Y - size.Y - gap * 3))
			)
			local placed = S.udim2(world, ghost.Position)
			x, y = placed.X.Offset - gap, placed.Y.Offset + extent.Y + gap - DRAG.target
		end
		assert(limit).MaxSize = Vector2.new(math.max(1, math.min(DRAG.width, bounds.X - gap * 4)), math.huge)
		frame.Position = UDim2.fromOffset(
			math.clamp(x + gap, gap, math.max(gap, bounds.X - size.X - gap)),
			math.clamp(y + DRAG.target, gap, math.max(gap, bounds.Y - size.Y - gap))
		)
	end
	local function update(current: DragSession)
		local frame, text = statusPanel()
		local hint = if current.target
			then "Move"
			elseif current.mode == "armed" then "Choose a destination"
			else "Cannot drop here"
		if current.mode == "armed" then
			local kind = effective()
			hint ..= " · " .. (if kind == "Gamepad"
				then "A: drop · B: cancel"
				elseif kind == "Touch" then "Tap a destination"
				else "Enter: drop · Esc: cancel · Tab: destination")
		end
		if text.Text ~= hint then text.Text = hint end
		frame.Visible = current.mode == "armed" or current.target == nil
		place(current)
	end
	local function hover(current: DragSession, target: S.Node?)
		if current.target ~= target then
			outline.Enabled = false
			current.target = target
		end
		if target then
			outline.Enabled = true
			if not outline:HasTag(DRAG.accepted) then outline:AddTag(DRAG.accepted) end
		end
		update(current)
	end
	local function over(at: Point): S.Node?
		local corner = S.vector2(world, drop.AbsolutePosition)
		local size = S.vector2(world, drop.AbsoluteSize)
		return if drop.Visible == true
				and at.X >= corner.X
				and at.Y >= corner.Y
				and at.X <= corner.X + size.X
				and at.Y <= corner.Y + size.Y
			then drop
			else nil
	end
	local function syncDetectors()
		local allowed = pointing()
		for _, detector in detectors do
			detector.Enabled = allowed
		end
	end
	local function release(current: DragSession, accepted: boolean)
		local ghost = current.ghost
		if S.reduced(world) or ghost.Parent == nil then
			ghost:Destroy()
			return
		end
		if accepted then
			local scale = S.create(world, "UIScale", "UIScale", ghost)
			travels.start(
				Theme.motion.travel,
				function(progress: number) scale.Scale = 1 - progress end,
				function() ghost:Destroy() end
			)
			return
		end
		local tile = tiles[current.id]
		local corner = S.vector2(world, tile.AbsolutePosition)
		local anchor = S.vector2(world, ghost.AnchorPoint)
		local layer = S.vector2(world, screen.AbsolutePosition)
		local from = S.udim2(world, ghost.Position)
		local goalX = corner.X + anchor.X * current.size.X - layer.X
		local goalY = corner.Y + anchor.Y * current.size.Y - layer.Y
		local fromX, fromY = from.X.Offset, from.Y.Offset
		local motion = travels.start(
			Theme.motion.travel,
			function(progress: number)
				ghost.Position = UDim2.fromOffset(
					math.round(fromX + (goalX - fromX) * progress),
					math.round(fromY + (goalY - fromY) * progress)
				)
			end,
			function()
				returning[current.id] = nil
				ghost:Destroy()
			end
		)
		returning[current.id] = function()
			returning[current.id] = nil
			travels.cancel(motion)
			ghost:Destroy()
		end
	end
	local function finish(accepted: boolean)
		local current = session
		if current == nil then return end
		session = nil
		cancel.Enabled = false
		assert(panel).Visible = false
		outline.Enabled = false
		local tile = tiles[current.id]
		tile:RemoveTag(DRAG.held)
		if accepted then tile.Parent = if destinations[current.id] == "GridB" then gridB else gridA end
		release(current, accepted)
	end
	local function begin(id: number, mode: DragMode, press: Point?)
		if session then return end
		local stopReturn = returning[id]
		if stopReturn then stopReturn() end
		local tile = tiles[id]
		local corner = S.vector2(world, tile.AbsolutePosition)
		local extent = S.vector2(world, tile.AbsoluteSize)
		local size: Point = { X = extent.X, Y = extent.Y }
		local offset: Point = if press
			then { X = press.X - corner.X, Y = press.Y - corner.Y }
			else { X = size.X / 2, Y = size.Y / 2 }
		local origin: Point = { X = corner.X + size.X / 2, Y = corner.Y + size.Y / 2 }
		local layer = S.vector2(world, screen.AbsolutePosition)
		local frame = statusPanel()
		frame.Visible = true
		local ghost = world.node(assert(tile:Clone()))
		for _, descendant in ghost:GetDescendants() do
			local node = world.node(descendant)
			if node:IsA "GuiObject" then
				node.Interactable, node.Active, node.Selectable = false, false, false
			end
		end
		ghost.Interactable, ghost.Active, ghost.Selectable = false, false, false
		ghost.Name, ghost.ZIndex = "DragGhost", 1000
		ghost.AnchorPoint = Vector2.new(
			if size.X > 0 then math.clamp(offset.X / size.X, 0, 1) else 0.5,
			if size.Y > 0 then math.clamp(offset.Y / size.Y, 0, 1) else 0.5
		)
		ghost.Size = UDim2.fromOffset(size.X, size.Y)
		local at = press or origin
		ghost.Position = UDim2.fromOffset(at.X - layer.X, at.Y - layer.Y)
		ghost.Parent = screen
		tile:AddTag(DRAG.held)
		cancel.Enabled = true
		local current: DragSession =
			{ id = id, mode = mode, ghost = ghost, size = size, origin = origin, position = press }
		session = current
		update(current)
	end
	local function dropHeld()
		local current = session
		if current == nil then return end
		destinations[current.id] = "GridB"
		finish(true)
	end
	drop = S.button(world, transfer, "Drop", "Move here", function()
		local current = session
		if current and current.mode == "armed" then dropHeld() end
	end)
	outline = S.create(world, "UIStroke", "DropOutline", drop)
	outline.Enabled = false
	outline.Thickness = 1
	outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	outline.BorderStrokePosition = Enum.BorderStrokePosition.Inner
	cancel = S.action(
		world,
		screen,
		"DragCancel",
		250,
		{ Enum.KeyCode.Escape, Enum.KeyCode.ButtonB },
		function() finish(false) end
	)
	cancel.Enabled = false
	for _, id in ids do
		local tile = S.button(world, gridA, "Tile" .. id, `Tile {id}`, function()
			if pointerPress[id] then
				pointerPress[id] = nil
				return
			end
			begin(id, "armed", nil)
		end)
		tiles[id] = tile
		tile.InputBegan:Connect(function(value: unknown)
			local kind = Screens.kind(value)
			if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
				pointerPress[id] = true
			end
		end)
		local detector = S.create(world, "UIDragDetector", "DragDetector", tile)
		detector.Archivable = false
		detector.DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane
		detector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		detectors[id] = detector
		local signals = Screens.detector(detector)
		signals.DragStart:Connect(function(position: unknown) origins[id] = point(position) end)
		signals.DragContinue:Connect(function(position: unknown)
			local at, origin = point(position), origins[id]
			if
				session == nil
				and origin
				and math.sqrt((at.X - origin.X) ^ 2 + (at.Y - origin.Y) ^ 2) >= S.DRAG_THRESHOLD
			then
				begin(id, "pointer", origin)
			end
			local current = session
			if current and current.id == id and current.mode == "pointer" then
				current.position = at
				local layer = S.vector2(world, screen.AbsolutePosition)
				current.ghost.Position = UDim2.fromOffset(at.X - layer.X, at.Y - layer.Y)
				hover(current, over(at))
			end
		end)
		signals.DragEnd:Connect(function(position: unknown)
			origins[id], pointerPress[id] = nil, nil
			local current = session
			if current and current.id == id and current.mode == "pointer" then
				local at = point(position)
				current.position = at
				hover(current, over(at))
				if current.target then
					dropHeld()
				else
					finish(false)
				end
			end
		end)
	end
	syncDetectors()
	if input then
		local events = Screens.events(input)
		local function changed()
			syncDetectors()
			local current = session
			if current then update(current) end
		end
		table.insert(watchers, events.LastInputTypeChanged:Connect(changed))
		for _, property in { "PreferredInput", "MouseEnabled", "TouchEnabled", "GamepadEnabled" } do
			table.insert(watchers, events:GetPropertyChangedSignal(property):Connect(changed))
		end
		local keys = input
		escape = keys.InputBegan:Connect(function(value: unknown)
			local code = Screens.key(value)
			if code == Enum.KeyCode.Escape and session and keys:GetFocusedTextBox() == nil then finish(false) end
		end)
	end
	if gui then
		local service = Screens.events(gui)
		table.insert(
			watchers,
			service:GetPropertyChangedSignal("SelectedObject"):Connect(function()
				local current = session
				if current and current.mode == "armed" then
					hover(current, if gui.SelectedObject == drop then drop else nil)
				end
			end)
		)
	end
	return escape
end
