--!strict
--!optimize 2
local Types = require "../types"
local Roblox = require "@verify/src/roblox"
type Node = Types.Node
type Binding = { name: string, keys: { unknown }, pressed: (() -> ())?, aim: ((unknown) -> ())? }
return function(create: (Types.Engine, string, string, Roblox.Instance?, { [string]: unknown }?) -> Node)
	local function inputs(
		world: Types.Engine,
		parent: Node,
		name: string,
		priority: number,
		bindings: { Binding }
	): Node
		local context = create(world, "InputContext", name)
		context.Priority = priority
		context.Sink = true
		for _, binding in bindings do
			local action = create(world, "InputAction", binding.name, context)
			if binding.aim then
				action.Type = world.types.Enum.InputActionType.Direction2D
				action.StateChanged:Connect(binding.aim)
			end
			for _, key in binding.keys do
				local bound = create(world, "InputBinding", "InputBinding", action)
				bound.KeyCode = key
			end
			local pressed = binding.pressed
			if pressed then action.Pressed:Connect(function(...: unknown) pressed() end) end
		end
		context.Parent = parent
		return context
	end

	local function action(
		world: Types.Engine,
		parent: Node,
		name: string,
		priority: number,
		keys: { unknown },
		pressed: (() -> ())?
	): Node
		return inputs(world, parent, name, priority, { { name = name, keys = keys, pressed = pressed } })
	end

	local function editing(world: Types.Engine, parent: Node, cancel: () -> ()): (Node, Node)
		local KeyCode = world.types.Enum.KeyCode
		local holding = action(world, parent, "TextEditing", 10000, {
			KeyCode.Up,
			KeyCode.Down,
			KeyCode.Left,
			KeyCode.Right,
			KeyCode.DPadUp,
			KeyCode.DPadDown,
			KeyCode.DPadLeft,
			KeyCode.DPadRight,
		})
		return holding, action(world, parent, "Cancel", 10000, { KeyCode.Escape, KeyCode.ButtonB }, cancel)
	end

	local function trap(world: Types.Engine, panel: Node)
		local Stop = world.types.Enum.SelectionBehavior.Stop
		panel.SelectionGroup = true
		panel.SelectionBehaviorUp = Stop
		panel.SelectionBehaviorDown = Stop
		panel.SelectionBehaviorLeft = Stop
		panel.SelectionBehaviorRight = Stop
	end

	return { inputs = inputs, action = action, editing = editing, trap = trap }
end
