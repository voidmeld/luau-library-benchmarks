--!strict
--!optimize 2
local Types = require "../types"
local Roblox = require "@verify/src/roblox"
local Nodes = require "./plain-nodes"
local rootsOf, selected, vector2, rgb = Nodes.rootsOf, Nodes.selected, Nodes.vector2, Nodes.rgb

local function rounded(value: number, places: number): string
	local text = string.format(`%.{places}f`, value)
	return if tonumber(text) == 0 then string.format(`%.{places}f`, 0) else text
end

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

local function extent(world: Types.Engine, node: Types.Node): string
	local at, size = vector2(world, node.AbsolutePosition), vector2(world, node.AbsoluteSize)
	return `at={rounded(at.X, 0)},{rounded(at.Y, 0)} extent={rounded(size.X, 0)}x{rounded(size.Y, 0)}`
end

local function plate(world: Types.Engine, node: Types.Node, facts: { string })
	local transparency = node:GetStyled "BackgroundTransparency"
	table.insert(facts, `bgAlpha={number(transparency, 3)}`)
	if type(transparency) == "number" and transparency < 1 then
		table.insert(facts, `bg={rgb(world, node:GetStyled "BackgroundColor3")}`)
	end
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
			table.insert(facts, `font={Nodes.typeface(world, node:GetStyled "FontFace")}`)
		end
	end
	if node:IsA "GuiObject" then plate(world, node, facts) end
	if world.layout and node:IsA "GuiBase2d" then table.insert(facts, extent(world, node)) end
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

return {
	observe = observe,
	facts = facts,
	shown = shown,
	number = number,
	rounded = rounded,
	extent = extent,
	plate = plate,
}
