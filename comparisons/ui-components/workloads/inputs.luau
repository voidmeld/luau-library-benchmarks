--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local Roblox = require "@verify/src/roblox"
type Field = S.Node & {
	Focused: Roblox.Signal<>,
	FocusLost: Roblox.Signal<boolean, unknown>,
	IsFocused: (S.Node) -> boolean,
}
export type Held = { GetState: (Held) -> boolean, Released: Roblox.Signal<> }
export type Dragged = {
	DragStart: Roblox.Signal<unknown>,
	DragContinue: Roblox.Signal<unknown>,
	DragEnd: Roblox.Signal<>,
}
export type Point = { X: number, Y: number }
export type Option = { value: string, label: string }
export type Segmented = { node: S.Node, segments: { [string]: S.Node }, choose: (string) -> () }
export type Adjusted = { refresh: () -> () }
export type Owned = { cleanups: { () -> () } }
export type InputService = S.Node & {
	GetLastInputType: (S.Node) -> unknown,
	LastInputTypeChanged: Roblox.Signal<unknown>,
	PreferredInput: unknown,
}

local SEGMENTED = "pl-segmented"
local SLIDES = "pl-segmented-slides"
local SEGMENT = "pl-segment"
local CURRENT = "pl-segment-current"
local SELECTION_FILL = "pl-segment-fill"
local STEPPER_TRACK = "pl-stepper-track"
local STEPPER_BUTTON = "pl-stepper-button"
local GLYPH = "pl-glyph"
local RAIL = "pl-slider-rail"
local SLIDER_FILL = "pl-slider-fill"
local THUMB = "pl-slider-thumb"

local SEGMENT_INSET = 3
local KNOB = 24
local REPEAT = table.freeze { delay = 0.4, interval = 0.1, burst = 5 }

local function segmentRules(world: Types.Engine, sheet: S.Node)
	local radius = Theme.radius.control + 2
	Theme.rule(world, sheet, "." .. SEGMENTED, Theme.plate "control")
	Theme.rule(world, sheet, `.{SEGMENTED}::UICorner`, Theme.corner(world, radius))
	Theme.rule(world, sheet, `.{SEGMENTED}::UIPadding`, Theme.padding(world, SEGMENT_INSET, SEGMENT_INSET))
	Theme.rule(
		world,
		sheet,
		"." .. SEGMENT,
		{ BackgroundTransparency = 1, TextColor3 = Theme.token "contentSecondary" }
	)
	Theme.rule(world, sheet, `.{SEGMENT}::UICorner`, Theme.corner(world, radius - SEGMENT_INSET))
	Theme.rule(world, sheet, "." .. SELECTION_FILL, Theme.plate "accent")
	Theme.rule(world, sheet, `.{SELECTION_FILL}::UICorner`, Theme.corner(world, radius - SEGMENT_INSET))
	Theme.rule(world, sheet, `.{SEGMENT}:Hover`, {
		BackgroundTransparency = 0,
		BackgroundColor3 = Theme.token "controlHover",
		TextColor3 = Theme.token "content",
	})
	Theme.rule(world, sheet, `.{SEGMENT}:Press`, {
		BackgroundTransparency = 0,
		BackgroundColor3 = Theme.token "controlPressed",
		TextColor3 = Theme.token "content",
	})
	Theme.rule(world, sheet, "." .. CURRENT, {
		BackgroundTransparency = 0,
		BackgroundColor3 = Theme.token "accent",
		TextColor3 = Theme.token "onAccent",
	})
	Theme.rule(world, sheet, `.{CURRENT}:Hover`, {
		BackgroundColor3 = Theme.token "accent",
		TextColor3 = Theme.token "onAccent",
	})
	Theme.rule(world, sheet, `.{CURRENT}:Press`, {
		BackgroundColor3 = Theme.token "accent",
		TextColor3 = Theme.token "onAccent",
	})
	Theme.rule(world, sheet, `.{SLIDES} > .{CURRENT}`, { BackgroundTransparency = 1 })
end

local function repeater(world: Types.Engine, holding: () -> boolean, fire: () -> (), stop: () -> ()): Roblox.Connection
	local elapsed, deadline = 0, REPEAT.delay
	return world.heartbeat:Connect(function(delta: number)
		if not holding() then
			stop()
			return
		end
		elapsed += delta
		local steps = 0
		while elapsed >= deadline and steps < REPEAT.burst do
			fire()
			deadline += REPEAT.interval
			steps += 1
		end
		if steps == REPEAT.burst then deadline = elapsed + REPEAT.interval end
	end)
end

local function channels(node: S.Node, property: string): string
	local values: { string } = {}
	for channel in string.gmatch(tostring(node:GetStyled(property)), "[%d%.%-e]+") do
		table.insert(values, tostring(math.round((tonumber(channel) or 0) * 255)))
	end
	return table.concat(values, ",")
end

local function segmented(
	world: Types.Engine,
	owned: Owned,
	name: string,
	options: { Option },
	initial: string,
	chosen: (string) -> ()
): Segmented
	local Enum, UDim, UDim2, Vector2 = world.types.Enum, world.types.UDim, world.types.UDim2, world.types.Vector2
	local track = S.create(world, "ScrollingFrame", name, nil, {
		Size = UDim2.new(1, 0, 0, 44 + 2 * SEGMENT_INSET),
		ScrollingDirection = Enum.ScrollingDirection.X,
		Selectable = false,
		AutomaticCanvasSize = Enum.AutomaticSize.None,
		CanvasSize = UDim2.fromScale(1, 1),
		ClipsDescendants = false,
	})
	track.ScrollingEnabled = false
	track.ScrollBarThickness = 0
	track.HorizontalScrollBarInset = Enum.ScrollBarInset.None
	track:AddTag(SEGMENTED)
	local layout = S.create(world, "UIListLayout", "UIListLayout", track, {
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 4),
	})
	layout.HorizontalFlex = Enum.UIFlexAlignment.Fill
	local segments: { [string]: S.Node } = {}
	local limits: { S.Node } = {}
	local current = initial
	local spring: S.SpringState = { position = 0, velocity = 0, reference = 0, target = 0 }
	local slide = S.create(world, "Folder", "Slide", track)
	local unit = S.create(world, "Frame", "SlideUnit", slide, { Size = UDim2.fromScale(1, 1) })
	unit.Visible = false
	local fill = S.create(world, "Frame", "SelectionFill", slide)
	fill.ZIndex = 0
	fill.Active = false
	fill.Visible = false
	fill:AddTag(SELECTION_FILL)
	local glide = S.spring(Theme.motion.springs.control)
	local stepping: Roblox.Connection? = nil
	local zero: Point = { X = 0, Y = 0 }
	local room: Point, whole: Point, origin: Point = zero, zero, zero
	local boxes: { [number]: { at: Point, size: Point } } = {}
	local slid = false
	local function rectAt(order: number): (Point?, Point?)
		local box = boxes[order]
		if box == nil or whole.X <= 0 or whole.Y <= 0 then return nil, nil end
		local at: Point, size: Point = box.at, box.size
		local x = math.clamp(at.X - origin.X, 0, room.X)
		local y = math.clamp(at.Y - origin.Y, 0, room.Y)
		return { X = x / whole.X, Y = y / whole.Y }, {
			X = math.min(size.X, room.X - x) / whole.X,
			Y = math.min(size.Y, room.Y - y) / whole.Y,
		}
	end
	local function render()
		local low = math.floor(spring.position)
		local t = spring.position - low
		local fromAt, fromSize = rectAt(low)
		local toAt, toSize = rectAt(low + 1)
		if room.X <= 0 or room.Y <= 0 then
			fromAt = nil
		elseif fromAt == nil or (t > 0 and toAt == nil) then
			fromAt, fromSize = rectAt(spring.target)
			t = 0
		end
		if fromAt and fromSize then
			local at, size = fromAt, fromSize
			if t > 0 and toAt and toSize then
				at = { X = fromAt.X + (toAt.X - fromAt.X) * t, Y = fromAt.Y + (toAt.Y - fromAt.Y) * t }
				size = { X = fromSize.X + (toSize.X - fromSize.X) * t, Y = fromSize.Y + (toSize.Y - fromSize.Y) * t }
			end
			fill.Position = UDim2.fromScale(at.X, at.Y)
			fill.Size = UDim2.fromScale(size.X, size.Y)
			if not slid then
				slid = true
				fill.Visible = true
				track:AddTag(SLIDES)
			end
		elseif slid then
			slid = false
			fill.Visible = false
			track:RemoveTag(SLIDES)
		end
	end
	local function settle()
		if stepping then
			stepping:Disconnect()
			stepping = nil
		end
	end
	local function advance(delta: number)
		if glide(spring, delta) then settle() end
		render()
	end
	local function choose(value: string)
		current = value
		for index, option in options do
			local segment = segments[option.value]
			if option.value == value then
				segment:AddTag(CURRENT)
				spring.reference, spring.target = spring.position, index
			else
				segment:RemoveTag(CURRENT)
			end
		end
		if stepping == nil and spring.position ~= spring.target then stepping = world.heartbeat:Connect(advance) end
	end
	for index, option in options do
		local segment = S.button(world, track, option.value, option.label, function()
			if current ~= option.value then
				choose(option.value)
				chosen(option.value)
			end
		end)
		segment.LayoutOrder = index
		segment.AutomaticSize = Enum.AutomaticSize.X
		segment:AddTag(SEGMENT)
		limits[index] = S.create(world, "UISizeConstraint", "UISizeConstraint", segment, {
			MinSize = Vector2.new(44 - 24, 0),
		})
		local flex = S.create(world, "UIFlexItem", "UIFlexItem", segment)
		flex.FlexMode = Enum.UIFlexMode.Grow
		segments[option.value] = segment
		if option.value == initial then
			segment:AddTag(CURRENT)
			spring.position, spring.reference, spring.target = index, index, index
		end
		local box: { at: Point, size: Point } =
			{ at = S.vector2(world, segment.AbsolutePosition), size = S.vector2(world, segment.AbsoluteSize) }
		boxes[index] = box
		segment:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
			box.at = S.vector2(world, segment.AbsolutePosition)
			render()
		end)
		segment:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			box.size = S.vector2(world, segment.AbsoluteSize)
			render()
		end)
	end
	local function measured()
		local width = S.vector2(world, track.AbsoluteSize).X
		for _, limit in limits do
			limit.MaxSize = Vector2.new(math.max(44, width - 2 * SEGMENT_INSET), math.huge)
		end
		render()
	end
	track:GetPropertyChangedSignal("AbsoluteSize"):Connect(measured)
	room = S.vector2(world, layout.AbsoluteContentSize)
	whole = S.vector2(world, unit.AbsoluteSize)
	origin = S.vector2(world, unit.AbsolutePosition)
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		room = S.vector2(world, layout.AbsoluteContentSize)
		render()
	end)
	unit:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		whole = S.vector2(world, unit.AbsoluteSize)
		render()
	end)
	unit:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
		origin = S.vector2(world, unit.AbsolutePosition)
		render()
	end)
	table.insert(owned.cleanups, settle)
	return { node = track, segments = segments, choose = choose }
end

local function adjustment(
	world: Types.Engine,
	screen: S.Node,
	owned: Owned,
	node: S.Node,
	read: () -> number,
	bounds: { min: number, max: number },
	apply: (number) -> (),
	cancel: (() -> ())?
): Adjusted
	local Enum = world.types.Enum
	local gui = world.guiService
	local held: S.Node? = nil
	local repeating: Roblox.Connection? = nil
	local entries: { { context: S.Node, direction: number, arrow: boolean } } = {}
	local cancelling: S.Node? = nil
	local inside = false
	local function active(): boolean return gui ~= nil and gui.SelectedObject == node and node.Interactable ~= false end
	local function movable(direction: number): boolean
		local value = read()
		return if direction < 0 then value > bounds.min else value < bounds.max
	end
	local function release()
		held = nil
		if repeating then
			repeating:Disconnect()
			repeating = nil
		end
	end
	local function start(action: S.Node, direction: number)
		release()
		if not active() or not movable(direction) then return end
		local state = (action :: unknown) :: Held
		local engaged = state:GetState()
		apply(direction)
		held = action
		repeating = repeater(
			world,
			function(): boolean
				return held == action and active() and movable(direction) and not (engaged and not state:GetState())
			end,
			function() apply(direction) end,
			release
		)
	end
	local function bind(name: string, keys: { unknown }, direction: number, arrow: boolean)
		local action: S.Node
		local label = "Adjust" .. name
		local context = S.action(world, screen, label, 250, keys, function() start(action, direction) end)
		action = world.node(assert(context:FindFirstChild(label)))
		local released = (action :: unknown) :: Held
		released.Released:Connect(function()
			if held == action then release() end
		end)
		table.insert(entries, { context = context, direction = direction, arrow = arrow })
	end
	bind("Decrease", { Enum.KeyCode.Comma, Enum.KeyCode.ButtonL1 }, -1, false)
	bind("Increase", { Enum.KeyCode.Period, Enum.KeyCode.ButtonR1 }, 1, false)
	bind("DecreaseArrow", { Enum.KeyCode.Left, Enum.KeyCode.DPadLeft }, -1, true)
	bind("IncreaseArrow", { Enum.KeyCode.Right, Enum.KeyCode.DPadRight }, 1, true)
	if cancel then
		cancelling = S.action(world, screen, "AdjustCancel", 100, { Enum.KeyCode.Escape, Enum.KeyCode.ButtonB }, cancel)
	end
	local function refresh()
		local now = active()
		if inside and not now and cancel then cancel() end
		inside = now
		for _, entry in entries do
			entry.context.Enabled = now and (not entry.arrow or movable(entry.direction))
		end
		if cancelling then cancelling.Enabled = now end
		if not now then release() end
	end
	if gui then
		local connection = gui:GetPropertyChangedSignal("SelectedObject"):Connect(refresh)
		table.insert(owned.cleanups, function() connection:Disconnect() end)
	end
	table.insert(owned.cleanups, release)
	refresh()
	return { refresh = refresh }
end

local function quantize(value: number, bounds: { min: number, max: number, step: number }): number
	local clamped = math.clamp(value, bounds.min, bounds.max)
	return math.clamp(
		bounds.min + math.floor((clamped - bounds.min) / bounds.step + 0.5) * bounds.step,
		bounds.min,
		bounds.max
	)
end

local function stepped(value: number, direction: number, bounds: { min: number, max: number, step: number }): number
	local delta = bounds.step * (if direction < 0 then -1 else 1)
	local nextValue = quantize(math.clamp(value, bounds.min, bounds.max) + delta, bounds)
	return if nextValue == quantize(value, bounds)
		then math.clamp(nextValue + delta, bounds.min, bounds.max)
		else nextValue
end

local function formatted(value: number): string
	if value == 0 then return "0" end
	if value % 1 == 0 then return string.format("%d", value) end
	local text = string.gsub(string.gsub(string.format("%.2f", value), "0+$", ""), "%.$", "")
	return if text == "-0" then "0" else text
end

local function release(owned: Owned)
	for index = #owned.cleanups, 1, -1 do
		owned.cleanups[index]()
	end
	table.clear(owned.cleanups)
end

local function service(value: unknown): InputService return value :: InputService end
local function dragged(value: unknown): Dragged return value :: Dragged end
local function field(value: unknown): Field return value :: Field end
local function facts(value: unknown): { UserInputType: unknown, KeyCode: unknown }
	return value :: { UserInputType: unknown, KeyCode: unknown }
end
local function path(value: unknown): S.Path return value :: S.Path end
local function events(value: unknown): { InputEnded: Roblox.Signal<unknown> }
	return value :: { InputEnded: Roblox.Signal<unknown> }
end
return {
	STEPPER_TRACK = STEPPER_TRACK,
	STEPPER_BUTTON = STEPPER_BUTTON,
	GLYPH = GLYPH,
	RAIL = RAIL,
	SLIDER_FILL = SLIDER_FILL,
	THUMB = THUMB,
	KNOB = KNOB,
	segmentRules = segmentRules,
	repeater = repeater,
	channels = channels,
	segmented = segmented,
	adjustment = adjustment,
	quantize = quantize,
	stepped = stepped,
	formatted = formatted,
	release = release,
	service = service,
	dragged = dragged,
	field = field,
	facts = facts,
	path = path,
	events = events,
}
