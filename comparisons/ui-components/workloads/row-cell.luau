--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local function rowCell(
	world: Types.Engine,
	parent: S.Node,
	index: number,
	size: unknown,
	position: unknown
): (S.Node, S.Node, S.Node)
	local UDim2 = world.types.UDim2
	local row = S.blank(world, tostring(index), parent, size)
	row.Position = position
	local content = S.blank(world, "Content", row, UDim2.fromScale(1, 1))
	local hit = S.create(world, "TextButton", "RowHit", content, {
		Text = "",
		BackgroundTransparency = 1,
		Selectable = true,
		Size = UDim2.fromScale(1, 1),
	})
	hit.AnchorPoint = world.types.Vector2.new(0.5, 0.5)
	hit.Position = UDim2.fromScale(0.5, 0.5)
	return row, content, hit
end

local function scroller(world: Types.Engine, name: string, size: unknown, canvas: unknown): (S.Node, S.Node)
	local Enum, UDim2 = world.types.Enum, world.types.UDim2
	local node = S.create(world, "ScrollingFrame", name, nil, {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Selectable = true,
		ClipsDescendants = true,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		AutomaticCanvasSize = Enum.AutomaticSize.None,
		Size = size,
		CanvasSize = canvas,
	})
	node.SelectionGroup = true
	node.ScrollBarThickness = 6
	return node, S.blank(world, "Items", node, UDim2.fromScale(1, 1))
end

return { cell = rowCell, scroller = scroller }
