--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Screens = require "./screens"
local press = Screens.press
type Motion = Screens.Motion
type Glide = { goal: number, delta: number, motion: Motion }

type Player = { id: number, name: string, score: number, wins: number }
type Sort = { column: string, direction: "ascending" | "descending" }
type Controls = {
	indexOfKey: ((number) -> number?)?,
}
type Column = { id: string, label: string, prefix: string, width: number, read: (Player) -> string | number }

local TABLE = table.freeze {
	head = "pl-tablehead",
	row = "pl-tablerow",
	heading = "pl-tableheading",
	rowHeight = 44,
	headerHeight = 40,
	cellInset = 12,
	scrollBar = 6,
}

local COLUMNS: { Column } = {
	{
		id = "name",
		label = "Player",
		prefix = "Name",
		width = 200,
		read = function(row: Player): string | number return row.name end,
	},
	{
		id = "score",
		label = "Score",
		prefix = "Score",
		width = 100,
		read = function(row: Player): string | number return row.score end,
	},
	{
		id = "wins",
		label = "Wins",
		prefix = "Wins",
		width = 100,
		read = function(row: Player): string | number return row.wins end,
	},
}

local function tableRules(world: Types.Engine, sheet: S.Node)
	Theme.rule(world, sheet, "." .. TABLE.head, Theme.plate "tableHeader")
	Theme.rule(world, sheet, "." .. TABLE.row, Theme.plate "tableRow")
	Theme.rule(
		world,
		sheet,
		`.{TABLE.head}::UICorner, .{TABLE.row}::UICorner`,
		Theme.corner(world, Theme.radius.control)
	)
	Theme.rule(world, sheet, `.{TABLE.row}::UIStroke`, {
		Color = Theme.token "surface",
		Thickness = 1,
		Transparency = 0,
		BorderStrokePosition = world.types.Enum.BorderStrokePosition.Inner,
	})
	Theme.rule(world, sheet, "." .. TABLE.heading, { BackgroundTransparency = 1 })
	Theme.dividers(world, sheet)
end

table.insert(workloads, {
	id = "leaderboard-100",
	iterations = 6,
	what = "Sort 100 retained player rows by name, replace every score and scroll down, press the Score header twice for ascending and descending order, then replace every score again and let moved rows finish their glide. Checkpoints report rows in motion without their geometry.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local initial: { Player } = {}
		for i = 1, 100 do
			table.insert(
				initial,
				{ id = i, name = string.format("Player %03d", i), score = i * 7 % 101, wins = i * 3 % 97 }
			)
		end
		local source = S.model(world, lane, initial)
		local initialSort: Sort? = { column = "name", direction = "ascending" }
		local sort = S.model(world, lane, initialSort)
		local controls: Controls = {}
		local rows = initial
		local currentSort: Sort = { column = "name", direction = "ascending" }
		local positions: { [number]: number } = {}
		local plainRows: { [number]: S.Node } = {}
		local plainScores: { [number]: S.Node } = {}
		local headings: { [string]: S.Node } = {}
		local gliding: { [S.Node]: Glide } = {}
		local glides = Screens.motions(world, Theme.motion.present)
		local body: S.Node? = nil
		local function compare(column: string, left: Player, right: Player): number
			if column == "name" then
				return if left.name == right.name then 0 elseif left.name < right.name then -1 else 1
			end
			local a = if column == "score" then left.score else left.wins
			local b = if column == "score" then right.score else right.wins
			return if a == b then 0 elseif a < b then -1 else 1
		end
		local function ordered(): { Player }
			local sourceIndex: { [number]: number } = {}
			for index, row in rows do
				sourceIndex[row.id] = index
			end
			local result = table.clone(rows)
			local column, descending = currentSort.column, currentSort.direction == "descending"
			table.sort(result, function(left: Player, right: Player): boolean
				local order = compare(column, left, right)
				if order == 0 then return sourceIndex[left.id] < sourceIndex[right.id] end
				return if descending then order > 0 else order < 0
			end)
			return result
		end
		local function visual(node: S.Node): number
			local entry = gliding[node]
			return if entry
				then entry.goal + entry.delta * (1 - entry.motion.progress)
				else S.udim2(world, node.Position).Y.Offset
		end
		local function glide(node: S.Node, goal: number, delta: number)
			local previous = gliding[node]
			if previous then glides.cancel(previous.motion) end
			local entry: Glide
			entry = {
				goal = goal,
				delta = delta,
				motion = glides.start(
					Theme.motion.glide,
					function() node.Position = world.types.UDim2.fromOffset(0, visual(node)) end,
					function()
						if gliding[node] == entry then gliding[node] = nil end
					end
				),
			}
			gliding[node] = entry
		end
		local function arrange(reset: boolean)
			local frame = assert(body)
			local _, reach = S.window(world, frame)
			local reduced = S.reduced(world)
			for index, row in ordered() do
				if positions[row.id] ~= index then
					positions[row.id] = index
					local node = plainRows[row.id]
					local offset = (index - 1) * TABLE.rowHeight
					local delta = visual(node) - offset
					local entry = gliding[node]
					if math.abs(delta) <= reach and not reduced then
						glide(node, offset, delta)
					elseif entry then
						entry.goal = offset
						node.Position = world.types.UDim2.fromOffset(0, visual(node))
					else
						node.Position = world.types.UDim2.fromOffset(0, offset)
					end
				end
			end
			if reset then
				local at = S.vector2(world, frame.CanvasPosition)
				frame.CanvasPosition = world.types.Vector2.new(at.X, 0)
			end
		end
		local function label(column: Column): string
			local suffix = if currentSort.column == column.id
				then (if currentSort.direction == "descending" then " ↓" else " ↑")
				else ""
			return column.label .. suffix
		end
		local function sortBy(next: Sort)
			currentSort = next
			for _, column in COLUMNS do
				headings[column.id].Text = label(column)
			end
			arrange(true)
		end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local columns: { Types.TableColumn<Player, number> } = {}
			for _, column in COLUMNS do
				local facet: Types.TableColumn<Player, number> = {
					id = column.id,
					label = column.label,
					value = column.read,
					width = column.width,
					resizable = false,
					render = function(current: Types.ReadOnlyValue<Player>)
						return UI.Text(column.prefix .. current:peek().id) {
							text = function(use: Types.Use) return tostring(column.read(use(current))) end,
						}
					end,
				}
				table.insert(columns, facet)
			end
			local spec: Types.KeyedTableSpec<Player, number> = {
				from = assert(source),
				key = function(row: Player) return row.id end,
				columns = columns,
				sort = assert(sort),
				mode = "all",
				controls = controls,
				Size = world.types.UDim2.fromOffset(640, 480),
			}
			return UI.Table "Leaderboard"(spec)
		end, function(screen, sheet)
			local Enum, UDim2, UDim = world.types.Enum, world.types.UDim2, world.types.UDim
			tableRules(world, sheet)
			local root = S.create(world, "Frame", "Leaderboard", screen, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClipsDescendants = true,
				Size = UDim2.fromOffset(640, 480),
			})
			local band = S.create(world, "Frame", "HeaderBand", root, {
				Size = UDim2.new(1, 0, 0, TABLE.headerHeight),
			})
			band:AddTag(TABLE.head)
			local header = S.blank(world, "Header", root, UDim2.new(1, -TABLE.scrollBar, 0, TABLE.headerHeight))
			S.create(world, "UIListLayout", "Layout", header, {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
			})
			for index, column in COLUMNS do
				local id = column.id
				local cell = S.blank(world, id, header, UDim2.new(0, column.width, 1, 0))
				cell.LayoutOrder = index
				local heading = S.button(world, cell, "Sort", label(column), function()
					local descending = currentSort.column == id and currentSort.direction == "ascending"
					sortBy { column = id, direction = if descending then "descending" else "ascending" }
				end)
				heading.Size = UDim2.fromScale(1, 1)
				heading.AutomaticSize = Enum.AutomaticSize.None
				heading.TextXAlignment = Enum.TextXAlignment.Left
				heading:AddTag(TABLE.heading)
				headings[id] = heading
				if index > 1 then
					local divider = S.create(world, "Frame", "ColumnDivider", cell, {
						Size = UDim2.new(0, 1, 0.6, 0),
					})
					divider.AnchorPoint = world.types.Vector2.new(0, 0.5)
					divider.Position = UDim2.fromScale(0, 0.5)
					divider.ZIndex = 2
					divider:AddTag(Theme.tags.divider)
				end
			end
			local frame = S.create(world, "ScrollingFrame", "Body", root, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, -TABLE.headerHeight),
				ScrollingDirection = Enum.ScrollingDirection.XY,
				CanvasSize = UDim2.fromOffset(400, #rows * TABLE.rowHeight),
			})
			frame.Position = UDim2.fromOffset(0, TABLE.headerHeight)
			frame.ScrollBarThickness = TABLE.scrollBar
			frame.SelectionGroup = true
			body = frame
			local items = S.blank(world, "Items", frame, UDim2.fromScale(1, 1))
			for index, row in rows do
				local node = S.create(world, "TextButton", tostring(row.id), items, {
					Text = "",
					AutoButtonColor = false,
					Selectable = true,
					ClipsDescendants = true,
					Size = UDim2.new(1, 0, 0, TABLE.rowHeight),
				})
				node.Position = UDim2.fromOffset(0, (index - 1) * TABLE.rowHeight)
				node:AddTag(TABLE.row)
				positions[row.id] = index
				plainRows[row.id] = node
				S.create(world, "UIListLayout", "Layout", node, {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
				})
				for order, column in COLUMNS do
					local cell = S.create(world, "Frame", column.id, node, {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ClipsDescendants = true,
						Size = UDim2.new(0, column.width, 1, 0),
					})
					cell.LayoutOrder = order
					local inset = S.create(world, "UIPadding", "Inset", cell)
					inset.PaddingLeft = UDim.new(0, TABLE.cellInset)
					inset.PaddingRight = UDim.new(0, TABLE.cellInset)
					local stack = S.create(world, "UIListLayout", "Layout", cell, {
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					stack.VerticalAlignment = Enum.VerticalAlignment.Center
					local text = S.fill(world, S.text(world, cell, column.prefix .. row.id, tostring(column.read(row))))
					text.AutoLocalize = false
					if column.id == "score" then plainScores[row.id] = text end
				end
			end
		end)
		return {
			step = function(index: number)
				if index == 1 then
					local next: Sort = { column = "name", direction = "ascending" }
					if lane == "facet" then
						assert(sort):set(next)
					else
						sortBy(next)
					end
				elseif index == 3 or index == 4 then
					press(world, "Header", "Score")
				elseif index == 6 then
					S.settle(world, Theme.motion.glide)
					return
				else
					if index == 2 then S.find(world, "Body").CanvasPosition = world.types.Vector2.new(0, 600) end
					local updated: { Player } = {}
					for _, row in rows do
						table.insert(
							updated,
							{ id = row.id, name = row.name, score = (row.score + index) % 101, wins = row.wins }
						)
					end
					rows = updated
					if lane == "facet" then
						assert(source):set(updated)
					else
						for _, row in rows do
							plainScores[row.id].Text = tostring(row.score)
						end
						if currentSort.column == "score" then arrange(false) end
					end
				end
				world.frame()
			end,
			snapshot = function()
				local order = if lane == "facet" then assert(assert(sort):peek()) else currentSort
				local result: { string } = { `sort={order.column}/{order.direction}` }
				for id = 1, 100 do
					local position = if lane == "facet" then assert(controls.indexOfKey)(id) else positions[id]
					table.insert(result, tostring(id) .. ":" .. tostring(position))
				end
				local frame = S.find(world, "Body")
				local top = S.vector2(world, frame.AbsolutePosition).Y - S.vector2(world, frame.CanvasPosition).Y
				local names: { string } = { "Leaderboard", "HeaderBand", "Header", "Body" }
				local moving: { string } = {}
				local plates: { string } = {}
				for id = 1, 100 do
					local index = if lane == "facet" then assert(controls.indexOfKey)(id) else positions[id]
					local row = assert(Screens.plateOf(world, "Name" .. id), "every row has a plate")
					local settled = not world.layout
						or S.rounded(S.vector2(world, row.AbsolutePosition).Y, 0)
							== S.rounded(top + (assert(index) - 1) * TABLE.rowHeight, 0)
					if id == 1 or id == 2 or id == 15 or id == 50 or id == 100 then
						table.insert(
							plates,
							`plate(Name{id}): {if settled then "" else "moving "}{Screens.describe(
								world,
								row,
								not settled
							)}`
						)
					end
					for _, column in COLUMNS do
						local prefix = column.prefix
						if settled then
							table.insert(names, prefix .. id)
						else
							table.insert(
								moving,
								`{prefix}{id}: moving {Screens.describe(world, S.find(world, prefix .. id), true)}`
							)
						end
					end
				end
				return table.concat({
					table.concat(result, ","),
					Screens.visibleWithin(world, "Header"),
					Screens.canvas(world, "Body"),
					table.concat(plates, "\n"),
					table.concat(moving, "\n"),
					S.observe(world, names),
				}, "\n")
			end,
			stop = function()
				table.clear(gliding)
				glides.stop()
				stop()
			end,
		}
	end,
})

return workloads
