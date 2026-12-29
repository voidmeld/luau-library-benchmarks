--!strict
--!optimize 2
local Types = require "../types"
local Roblox = require "@verify/src/roblox"
export type Node = Types.Node
return function(
	rootsOf: (Types.Engine) -> { Roblox.Instance },
	rounded: (number, number) -> string,
	selected: (Types.Engine) -> Node?,
	rgb: (Types.Engine, unknown) -> string,
	typeface: (Types.Engine, unknown) -> string,
	vector2: (Types.Engine, unknown) -> { X: number, Y: number, Magnitude: number }
)
	local function number(value: unknown, places: number): string
		return if type(value) == "number" then rounded(value, places) else tostring(value)
	end

	local function shown(world: Types.Engine, node: Roblox.Instance): boolean
		local at: Roblox.Instance? = node
		while at ~= nil and at ~= world.target do
			if at:IsA "GuiObject" and at.Visible == false then return false end
			if at:IsA "CanvasGroup" and type(at.GroupTransparency) == "number" and at.GroupTransparency >= 0.999 then
				return false
			end
			if at:IsA "LayerCollector" and at.Enabled == false then return false end
			at = at.Parent
		end
		return at ~= nil
	end

	local function contexts(world: Types.Engine): string
		local found: { { priority: number, keys: string } } = {}
		for _, root in rootsOf(world) do
			for _, node in root:GetDescendants() do
				if
					node:IsA "InputContext"
					and node.Enabled == true
					and node.Sink == true
					and node.Name ~= "FacetTraversal"
				then
					local keys: { string } = {}
					for _, action in node:GetChildren() do
						if action:IsA "InputAction" and action.Enabled ~= false then
							for _, binding in action:GetChildren() do
								if binding:IsA "InputBinding" then
									table.insert(keys, (string.match(tostring(binding.KeyCode), "[^.]+$") or "?"))
								end
							end
						end
					end
					table.sort(keys)
					local priority = node.Priority
					table.insert(found, {
						priority = if type(priority) == "number" then priority else 0,
						keys = table.concat(keys, "+"),
					})
				end
			end
		end
		table.sort(
			found,
			function(left: { priority: number, keys: string }, right: { priority: number, keys: string }): boolean
				if left.priority ~= right.priority then return left.priority > right.priority end
				return left.keys < right.keys
			end
		)
		local rows: { string } = {}
		for _, entry in found do
			table.insert(rows, `{entry.priority}:{entry.keys}`)
		end
		return table.concat(rows, ";")
	end

	local function facts(world: Types.Engine, label: string, found: Roblox.Instance?): string
		if found == nil then return label .. ": absent" end
		local node = world.node(found)
		local facts: { string } = { label .. ":", if shown(world, node) then "shown" else "hidden" }
		if node:IsA "TextLabel" or node:IsA "TextButton" or node:IsA "TextBox" then
			local value = tostring(node.Text)
			table.insert(facts, `text={value}`)
			if value ~= "" then
				table.insert(facts, `ink={rgb(world, node:GetStyled "TextColor3")}`)
				table.insert(facts, `alpha={number(node:GetStyled "TextTransparency", 3)}`)
				table.insert(facts, `size={number(node:GetStyled "TextSize", 1)}`)
				table.insert(facts, `font={typeface(world, node:GetStyled "FontFace")}`)
			end
		end
		if node:IsA "GuiObject" then
			local transparency = node:GetStyled "BackgroundTransparency"
			table.insert(facts, `bgAlpha={number(transparency, 3)}`)
			if type(transparency) == "number" and transparency < 1 then
				table.insert(facts, `bg={rgb(world, node:GetStyled "BackgroundColor3")}`)
			end
		end
		if world.layout and node:IsA "GuiBase2d" then
			local at, size = vector2(world, node.AbsolutePosition), vector2(world, node.AbsoluteSize)
			table.insert(facts, `at={rounded(at.X, 0)},{rounded(at.Y, 0)}`)
			table.insert(facts, `extent={rounded(size.X, 0)}x{rounded(size.Y, 0)}`)
		end
		return table.concat(facts, " ")
	end

	local function observe(world: Types.Engine, names: { string }): string
		local rows: { string } = {}
		for _, name in names do
			table.insert(rows, facts(world, name, world.target:FindFirstChild(name, true)))
		end
		local current = selected(world)
		table.insert(rows, `selected={if current then tostring(current.Name) else "none"}`)
		table.insert(rows, `inputs={contexts(world)}`)
		return table.concat(rows, "\n")
	end

	return { observe = observe, facts = facts, shown = shown, number = number }
end
