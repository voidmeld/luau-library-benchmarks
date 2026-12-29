--!strict
--!optimize 2
local Types = require "../types"
local Theme = require "./plain-theme"
local Nodes = require "./plain-nodes"
local Widgets = require "./plain-widgets"
local Input = require "./plain-input"
local Observe = require "./observe"
local Roblox = require "@verify/src/roblox"
local Datatypes = require "@verify/src/roblox/datatypes"
export type Node = Types.Node
export type Path = { SetControlPoints: (Path, { unknown }) -> () }
type Tweener = { Create: (Tweener, Node, unknown, { [string]: unknown }) -> Node }
type Playable = { Play: (Playable) -> () }

local create, vector2, udim2, selected = Nodes.create, Nodes.vector2, Nodes.udim2, Nodes.selected
local inputs, rootsOf = Input.inputs, Nodes.rootsOf
local FRAME = 1 / 60
local SETTLE_MARGIN = 0.05

local function settle(world: Types.Engine, seconds: number) world.frame(seconds + SETTLE_MARGIN) end

local function frames(world: Types.Engine, count: number, seconds: number?)
	for _ = 1, count do
		world.frame(seconds)
	end
end

local function model<T>(world: Types.World, lane: Types.Lane, value: T): Types.Value<T>?
	return if lane == "facet" then world.Compose.cell(value) else nil
end

local function motion(world: Types.World, lane: Types.Lane): Types.Motion
	return if lane == "facet" then world.motion else Theme.motion
end

local function controls(world: Types.World, environment: Types.Props): Types.Controls
	return world.Facet.controls(world.runtime, {
		types = world.types,
		services = {
			TextService = world.textService,
			GuiService = world.guiService,
			UserInputService = world.inputService,
		},
		environment = environment,
	})
end

local function simulated(world: Types.Engine): boolean return world.tweenService == nil end

local function blank(world: Types.Engine, name: string, parent: Roblox.Instance?, size: unknown): Node
	return create(world, "Frame", name, parent, { BackgroundTransparency = 1, BorderSizePixel = 0, Size = size })
end

local function hit(world: Types.Engine, name: string, parent: Node, selectable: boolean, size: unknown): Node
	return create(world, "TextButton", name, parent, {
		Text = "",
		AutoButtonColor = false,
		Selectable = selectable,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = size,
	})
end

local function each<T>(count: number, make: (number) -> T): { T }
	local made: { T } = {}
	for index = 1, count do
		table.insert(made, make(index))
	end
	return made
end

local function list(world: Types.Engine, parent: Node, name: string, gap: number, centred: boolean?): Node
	local Enum = world.types.Enum
	local layout = create(world, "UIListLayout", name, parent, {
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = if gap > 0 then world.types.UDim.new(0, gap) else nil,
	})
	if centred then layout.VerticalAlignment = Enum.VerticalAlignment.Center end
	return layout
end

local function onSelected(world: Types.Engine, changed: () -> ()): () -> ()
	local gui = world.guiService
	if gui == nil then
		return function() end
	end
	local connection = gui:GetPropertyChangedSignal("SelectedObject"):Connect(changed)
	return function() connection:Disconnect() end
end

local function find(world: Types.Engine, name: string): Node
	return world.node((assert(world.target:FindFirstChild(name, true), "missing node " .. name)))
end

local function tag(node: Node, ...: string)
	for _, name in { ... } do
		node:AddTag(name)
	end
end

local function named(world: Types.Engine, prefix: string, count: number): { Node }
	return each(count, function(index: number): Node return find(world, prefix .. index) end)
end

local function fire(world: Types.Engine, name: string, event: string, ...: unknown)
	world.fire(find(world, name), event, ...)
end

type Tweens = { service: Node, live: { [Node]: boolean }, stop: () -> () }
local tweening: { [Types.Engine]: Tweens } = {}
setmetatable(tweening, { __mode = "k" })

local function tweensFor(world: Types.Engine): Tweens
	local existing = tweening[world]
	if existing then return existing end
	local service: Node = world.tweenService or world.new "TweenService"
	local live: { [Node]: boolean } = {}
	local created: Tweens = {
		service = service,
		live = live,
		stop = function()
			for tween in live do
				tween:Destroy()
			end
			table.clear(live)
			if world.tweenService == nil then service:Destroy() end
			tweening[world] = nil
		end,
	}
	tweening[world] = created
	return created
end

local function easing(world: Types.Engine, ease: string): (Datatypes.EnumMember, Datatypes.EnumMember)
	local Enum = world.types.Enum
	local direction, name = string.match(ease, "^(%l+)(%u%a*)$")
	return if direction and name then Enum.EasingStyle[name] else Enum.EasingStyle.Linear,
		if direction == "inOut"
			then Enum.EasingDirection.InOut
			elseif direction == "in" then Enum.EasingDirection.In
			else Enum.EasingDirection.Out
end

export type SpringState = { position: number, velocity: number, target: number, reference: number }

local function spring(config: Theme.Spring): (SpringState, number) -> boolean
	local stiffness = (2 * math.pi / config.period) ^ 2
	local drag = 2 * config.damping * 2 * math.pi / config.period
	return function(state: SpringState, delta: number): boolean
		local remaining = math.min(delta, config.limit)
		while remaining > 0 do
			local h = if remaining > config.step then config.step else remaining
			remaining -= h
			state.velocity += (-stiffness * (state.position - state.target) - drag * state.velocity) * h
			state.position += state.velocity * h
		end
		local epsilon = math.max(math.abs(state.reference - state.target) * config.tolerance, config.tolerance)
		if math.abs(state.position - state.target) <= epsilon and math.abs(state.velocity) * config.step <= epsilon then
			state.position, state.velocity = state.target, 0
			return true
		end
		return false
	end
end

local function animate(
	world: Types.Engine,
	node: Node,
	seconds: number,
	ease: string,
	goal: { [string]: unknown },
	done: (() -> ())?
)
	local tweens = tweensFor(world)
	local info = world.types.TweenInfo.new(seconds, easing(world, ease))
	local tween = ((tweens.service :: unknown) :: Tweener):Create(node, info, goal)
	tweens.live[tween] = true
	tween.Completed:Connect(function()
		tweens.live[tween] = nil
		tween:Destroy()
		if done then done() end
	end)
	local playable = (tween :: unknown) :: Playable
	playable:Play()
end

local function reduced(world: Types.Engine): boolean
	local gui = world.guiService
	return gui ~= nil and gui.ReducedMotionEnabled == true
end

local function window(world: Types.Engine, node: Node): (number, number)
	local value = node.AbsoluteWindowSize
	if world.types.typeof(value) ~= "Vector2" then return 0, 0 end
	local size = vector2(world, value)
	return size.X, size.Y
end

local function returnKey(world: Types.Engine): { UserInputType: unknown, KeyCode: unknown }
	return { UserInputType = world.types.Enum.UserInputType.Keyboard, KeyCode = world.types.Enum.KeyCode.Return }
end

local function focus(world: Types.Engine, target: Node): () -> ()
	local gui: Node? = world.guiService
	if gui == nil then
		return function() end
	end
	local service = gui
	local previous = service.SelectedObject
	service.SelectedObject = target
	return function()
		if service.SelectedObject == target then service.SelectedObject = previous end
	end
end

local function sinks(world: Types.Engine): number
	local count = 0
	for _, root in rootsOf(world) do
		for _, node in root:GetDescendants() do
			if
				node:IsA "InputContext"
				and node.Sink == true
				and node.Enabled == true
				and node.Name ~= "FacetTraversal"
			then
				count += 1
			end
		end
	end
	return count
end

local function keyboard(world: Types.Engine, screen: Node): () -> ()
	local gui = world.guiService
	if gui == nil then
		return function() end
	end
	local input = world.inputService
	local function typing(): boolean return input ~= nil and input:GetFocusedTextBox() ~= nil end
	local function activatable(): Node?
		local node = selected(world)
		return if node and node:IsDescendantOf(screen) and Widgets.activations[node] then node else nil
	end
	local Enum = world.types.Enum
	local context = inputs(world, screen, "PlainKeyboardActivation", 5000, {
		{
			name = "Activate",
			keys = { Enum.KeyCode.Return, Enum.KeyCode.Space },
			pressed = function()
				local node = activatable()
				if node and node.Interactable ~= false and not typing() then Widgets.activations[node]() end
			end,
		},
	})
	local function sync() context.Enabled = activatable() ~= nil and not typing() end
	local stop = onSelected(world, sync)
	sync()
	return stop
end

local function mount(
	world: Types.World,
	lane: Types.Lane,
	facet: () -> Node,
	plain: (Node, Node) -> (),
	ownFacetTheme: boolean?
): () -> ()
	if lane == "facet" then
		local Host, Facet, runtime = world.Host, world.Facet, world.runtime
		return runtime.mount(function()
			return world.UI.provide(function()
				if ownFacetTheme then
					local bare: Types.Props = { Name = "Comparison", facet() }
					return Host.ScreenGui(bare)
				end
				local content = facet()
				local sheet =
					Facet.themes.createStyleSheet(runtime, Facet.themes.neutralPackage(), { types = world.types })
				local link = Host.StyleLink { StyleSheet = world.Compose.static(sheet) }
				local props: Types.Props = { Name = "Comparison", sheet, link, content }
				return Host.ScreenGui(props)
			end)
		end, world.target)
	end
	local screen = create(world, "ScreenGui", "Comparison", nil, {
		ZIndexBehavior = world.types.Enum.ZIndexBehavior.Sibling,
	})
	local sheet, unstyle = Theme.create(world, screen)
	plain(screen, sheet)
	screen.Parent = world.target
	local stopKeyboard = keyboard(world, screen)
	return function()
		stopKeyboard()
		for node in Widgets.activations do
			if node.Parent == nil or node:IsDescendantOf(screen) then Widgets.activations[node] = nil end
		end
		unstyle()
		Widgets.releaseRequests(world)
		local tweens = tweening[world]
		if tweens then tweens.stop() end
		screen:Destroy()
	end
end

local function fraction(world: Types.Engine, name: string): string
	local clip = find(world, name):FindFirstChild("Fill1", true)
	assert(clip)
	local size: unknown = clip.Size
	return string.format("%.4f", udim2(world, size).X.Scale)
end

return {
	place = Nodes.place,
	FRAME = FRAME,
	settle = settle,
	frames = frames,
	vector2 = vector2,
	udim2 = udim2,
	model = model,
	motion = motion,
	controls = controls,
	simulated = simulated,
	create = create,
	blank = blank,
	hit = hit,
	padding = Nodes.padding,
	find = find,
	text = Widgets.text,
	fill = Widgets.fill,
	cardText = Widgets.cardText,
	button = Widgets.button,
	tag = tag,
	setText = Widgets.setText,
	stack = Widgets.stack,
	fire = fire,
	observe = Observe.observe,
	facts = Observe.facts,
	shown = Observe.shown,
	rgb = Nodes.rgb,
	rounded = Observe.rounded,
	number = Observe.number,
	extent = Observe.extent,
	plate = Observe.plate,
	mount = mount,
	each = each,
	named = named,
	list = list,
	onSelected = onSelected,
	grid = Widgets.grid,
	progress = Widgets.progress,
	fraction = fraction,
	animate = animate,
	inputs = Input.inputs,
	TARGET = Widgets.TARGET,
	DRAG_THRESHOLD = Widgets.DRAG_THRESHOLD,
	easing = easing,
	spring = spring,
	targetFloor = Widgets.targetFloor,
	selected = selected,
	reduced = reduced,
	window = window,
	returnKey = returnKey,
	action = Input.action,
	editing = Input.editing,
	trap = Input.trap,
	focus = focus,
	sinks = sinks,
}
