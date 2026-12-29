--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local rowCell = require "./row-cell"
local workloads: { Types.Workload } = {}
table.insert(workloads, {
	id = "gamepad-grid-6x6",
	iterations = 35,
	nativeSelection = true,
	what = "Walk all 36 retained cells of a six by six grid in a snake path. Both hosts send D-pad keys through their input host and check native selection. Facet uses VirtualGrid with its focus scope; plain uses transparent selectable hit buttons over text cells. Both hold Home, End, page and direction keys in priority 200 InputContexts while the grid holds selection.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		type Focus = {
			current: Types.ReadOnlyValue<number?>?,
			focus: ((number) -> boolean)?,
			move: ((string) -> number?)?,
		}
		local focus: Focus = {}
		local data: { number } = {}
		local columns, count, size, gap, edge, viewport = 6, 36, 44, 8, 4, 360
		local width = (viewport - 2 * edge - (columns - 1) * gap) / columns
		local rows: { S.Node } = {}
		local hits: { S.Node } = {}
		local cleanups: { () -> () } = {}
		local focusFirst: () -> () = function() end
		local current, expected = 1, 1
		for i = 1, count do
			table.insert(data, i)
		end
		local mounted = S.mount(world, lane, function()
			return world.UI.VirtualGrid "SelectionGrid" {
				from = data,
				key = function(value: number) return value end,
				columns = columns,
				itemSize = size,
				gap = gap,
				mode = "all",
				measure = false,
				focus = focus,
				initialFocus = 1,
				autoFocus = true,
				onActivate = function() end,
				Size = world.types.UDim2.fromOffset(viewport, viewport),
				render = function(value: Types.ReadOnlyValue<number>)
					return world.UI.Text("GridCell" .. value:peek()) { text = `Cell {value:peek()}` }
				end,
			}
		end, function(screen)
			local Enum, UDim2 = world.types.Enum, world.types.UDim2
			local grid = S.create(world, "ScrollingFrame", "SelectionGrid", nil, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Selectable = true,
				ClipsDescendants = true,
				ScrollingDirection = Enum.ScrollingDirection.Y,
				AutomaticCanvasSize = Enum.AutomaticSize.None,
				Size = UDim2.fromOffset(viewport, viewport),
				CanvasSize = UDim2.fromOffset(0, math.ceil(count / columns) * (size + gap) - gap + 2 * edge),
			})
			grid.SelectionGroup = true
			grid.ScrollBarThickness = 6
			local items = S.blank(world, "Items", grid, UDim2.fromScale(1, 1))
			S.padding(world, items, edge, edge)
			for i = 1, count do
				local column, line = (i - 1) % columns, (i - 1) // columns
				local row, content, hit = rowCell(
					world,
					items,
					i,
					UDim2.fromOffset(width, size),
					UDim2.fromOffset(column * (width + gap), line * (size + gap))
				)
				row.LayoutOrder = i
				S.fill(world, S.text(world, content, "GridCell" .. i, `Cell {i}`))
				rows[i], hits[i] = row, hit
			end
			local gui = world.guiService
			local function select(index: number)
				local target = hits[math.clamp(index, 1, count)]
				if gui and gui.SelectedObject ~= target then gui.SelectedObject = target end
			end
			local function at(): number?
				local selected = S.selected(world)
				for index, hit in hits do
					if hit == selected then return index end
				end
				return nil
			end
			local function move(step: number, across: boolean)
				local index = at()
				if index == nil then return end
				local column = (index - 1) % columns
				if across and (column + step < 0 or column + step >= columns) then return end
				local target = index + (if across then step else step * columns)
				if target >= 1 and target <= count then select(target) end
			end
			local function page(step: number)
				local index = at()
				if index == nil then return end
				local reach = math.max(viewport, size)
				local target = index
				local probe = index + step * columns
				while probe >= 1 and probe <= count do
					local distance = math.abs((probe - 1) // columns - (index - 1) // columns) * (size + gap) + size
					if distance > reach then break end
					target = probe
					probe += step * columns
				end
				select(target)
			end
			local KeyCode = Enum.KeyCode
			local function bind(name: string, keys: { unknown }, pressed: () -> ()): S.Node
				return S.action(world, screen, name, 200, keys, pressed)
			end
			local contexts = {
				bind("CollectionLeft", { KeyCode.Left, KeyCode.DPadLeft }, function() move(-1, true) end),
				bind("CollectionRight", { KeyCode.Right, KeyCode.DPadRight }, function() move(1, true) end),
				bind("CollectionUp", { KeyCode.Up, KeyCode.DPadUp }, function() move(-1, false) end),
				bind("CollectionDown", { KeyCode.Down, KeyCode.DPadDown }, function() move(1, false) end),
				bind("CollectionPageDown", { KeyCode.PageDown, KeyCode.ButtonR2 }, function() page(1) end),
				bind("CollectionPageUp", { KeyCode.PageUp, KeyCode.ButtonL2 }, function() page(-1) end),
				bind("CollectionFirst", { KeyCode.Home }, function() select(1) end),
				bind("CollectionLast", { KeyCode.End }, function() select(count) end),
			}
			local enabled: boolean? = nil
			local function sync()
				local inside = at() ~= nil
				if inside == enabled then return end
				enabled = inside
				for _, context in contexts do
					context.Enabled = inside
				end
			end
			if gui then
				local previous = gui.SelectedObject
				local connection = gui:GetPropertyChangedSignal("SelectedObject"):Connect(sync)
				table.insert(cleanups, function()
					connection:Disconnect()
					if gui.SelectedObject ~= nil and at() ~= nil then gui.SelectedObject = previous end
				end)
			end
			sync()
			grid.Parent = screen
			focusFirst = function() select(1) end
		end)
		focusFirst()
		world.pin(S.find(world, "SelectionGrid"), viewport, viewport)
		if world.key then world.key(world.types.Enum.KeyCode.DPadLeft) end
		if lane == "facet" then
			for i = 1, count do
				rows[i] = world.node(assert(S.find(world, "GridCell" .. i):FindFirstAncestor(tostring(i))))
			end
		end
		local function stop()
			for index = #cleanups, 1, -1 do
				cleanups[index]()
			end
			mounted()
		end
		local function landed(): number?
			local selected = S.selected(world)
			if selected == nil then return nil end
			for index, row in rows do
				if selected:IsDescendantOf(row) then return index end
			end
			return nil
		end
		return {
			step = function(index: number)
				local position = (index - 1) % columns
				local line = (index - 1) // columns
				local down = position == columns - 1
				local right = line % 2 == 0
				local direction = if down then "down" elseif right then "right" else "left"
				expected += if down then columns elseif right then 1 else -1
				if world.key then
					world.key(
						world.types.Enum.KeyCode[if down then "DPadDown" elseif right then "DPadRight" else "DPadLeft"]
					)
				elseif lane == "facet" then
					assert(focus.move)(direction)
				else
					current += if down then columns elseif right then 1 else -1
				end
				world.frame()
			end,
			snapshot = function()
				local selected = if lane == "facet" then assert(focus.current):peek() else current
				if world.key then
					local native = landed()
					assert(
						native ~= nil and (lane == "plain" or native == selected),
						"native selection left the focused grid cell"
					)
					selected = native
				end
				assert(selected == expected, "directional input did not reach the expected grid cell")
				return `{selected}\n{S.observe(world, { "SelectionGrid", "Items", "GridCell1", "GridCell" .. expected })}`
			end,
			stop = stop,
		}
	end,
})

return workloads
