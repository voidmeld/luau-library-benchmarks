--!strict
--!optimize 2
local Types = require "../types"
local Roblox = require "@verify/src/roblox"
type Node = Types.Node
type Properties = { [string]: unknown }
export type Vector = { X: number, Y: number, Magnitude: number }
type Scaled = { Scale: number, Offset: number }
type Dimensions = { X: Scaled, Y: Scaled }
type Rgb = { R: number, G: number, B: number }
type Typeface = { Family: string, Weight: unknown, Style: unknown }

local function vector2(world: Types.Engine, value: unknown): Vector
	assert(world.types.typeof(value) == "Vector2", "expected a Vector2")
	return value :: Vector
end

local function udim2(world: Types.Engine, value: unknown): Dimensions
	assert(world.types.typeof(value) == "UDim2", "expected a UDim2")
	return value :: Dimensions
end

local ordered: { [Node]: number } = {}
setmetatable(ordered, { __mode = "ks" })

local function place(node: Node, parent: Roblox.Instance?)
	if parent ~= nil then
		local container = parent :: Node
		local count = ordered[container]
		if count ~= nil and node:IsA "GuiObject" then
			count += 1
			ordered[container] = count
			node.LayoutOrder = count
		end
	end
	node.Parent = parent
end

local function create(
	world: Types.Engine,
	class: string,
	name: string,
	parent: Roblox.Instance?,
	props: Properties?
): Node
	local node: Node = world.new(class)
	node.Name = name
	if props then
		for key, value in props do
			node[key] = value
		end
	end
	place(node, parent)
	return node
end

local function padding(world: Types.Engine, parent: Node, x: number, y: number, bottom: number?): Node
	local UDim = world.types.UDim
	local node = create(world, "UIPadding", "UIPadding", parent)
	node.PaddingLeft, node.PaddingRight = UDim.new(0, x), UDim.new(0, x)
	node.PaddingTop, node.PaddingBottom = UDim.new(0, y), UDim.new(0, bottom or y)
	return node
end

local function rootsOf(world: Types.Engine): { Roblox.Instance }
	return if world.inputRoots then world.inputRoots() else { world.target }
end

local function selected(world: Types.Engine): Node?
	local gui = world.guiService
	return if gui then gui.SelectedObject :: Node? else nil
end

local function rgb(world: Types.Engine, value: unknown): string
	if world.types.typeof(value) ~= "Color3" then return tostring(value) end
	local color = value :: Rgb
	return `{math.round(color.R * 255)},{math.round(color.G * 255)},{math.round(color.B * 255)}`
end

local function typeface(world: Types.Engine, value: unknown): string
	if world.types.typeof(value) ~= "Font" then return tostring(value) end
	local face = value :: Typeface
	local family = string.match(face.Family, "([^/]+)%.json$") or face.Family
	return `{family}/{string.match(tostring(face.Weight), "[^.]+$")}/{string.match(tostring(face.Style), "[^.]+$")}`
end

return {
	rgb = rgb,
	typeface = typeface,
	vector2 = vector2,
	udim2 = udim2,
	ordered = ordered,
	place = place,
	create = create,
	padding = padding,
	rootsOf = rootsOf,
	selected = selected,
}
