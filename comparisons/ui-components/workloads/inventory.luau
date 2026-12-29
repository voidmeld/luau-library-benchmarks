--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Collections = require "./collections"
local label = Collections.label
table.insert(workloads, {
	id = "inventory-" .. Collections.INVENTORY_SLOTS,
	iterations = 40,
	what = `Select among {Collections.INVENTORY_SLOTS} retained slots 40 times; each slot has an activation target and selected state.`,
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local columns = 10
		local initial: { [number]: boolean } = { [1] = true }
		local selected = S.model(world, lane, initial)
		local data: { number } = {}
		for i = 1, Collections.INVENTORY_SLOTS do
			table.insert(data, i)
		end
		local current = 1
		local expected = 1
		local labels: { S.Node } = {}
		local targets: { S.Node } = {}
		local release: () -> () = function() end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local spec: Types.KeyedCollectionSpec<number, number> = {
				from = data,
				key = function(id: number) return id end,
				mode = "all",
				columns = columns,
				itemSize = Collections.SLOT,
				gap = Collections.GAP,
				measure = false,
				selection = assert(selected),
				Size = world.types.UDim2.fromOffset(640, 480),
				render = function(item: Types.ReadOnlyValue<number>)
					return UI.Text("Slot" .. item:peek()) {
						Size = world.types.UDim2.fromScale(1, 0),
						AutomaticSize = world.types.Enum.AutomaticSize.Y,
						text = function(use: Types.Use) return `Item {use(item)}` end,
					}
				end,
			}
			return UI.VirtualGrid "Inventory"(spec)
		end, function(screen, styles)
			local UDim2 = world.types.UDim2
			Theme.rule(world, styles, "." .. Collections.TAGS.row, Theme.plate "control")
			Theme.rule(world, styles, `.{Collections.TAGS.row}::UICorner`, Theme.corner(world, 8))
			Theme.rule(world, styles, `.{Collections.TAGS.row}::UIStroke`, {
				Color = Theme.token "surface",
				Thickness = 1,
				Transparency = 0,
				BorderStrokePosition = world.types.Enum.BorderStrokePosition.Inner,
			})
			Theme.rule(
				world,
				styles,
				`.{Collections.TAGS.row}.{Theme.tags.selected}`,
				{ BackgroundColor3 = Theme.token "controlSelected" }
			)
			local rows = math.ceil(Collections.INVENTORY_SLOTS / columns)
			local root = Collections.collection(world, screen, "Inventory", 640, 480)
			root.CanvasSize = UDim2.fromOffset(
				0,
				2 * Collections.EDGE + rows * (Collections.SLOT + Collections.GAP) - Collections.GAP
			)
			local items = S.blank(world, "Items", root, UDim2.fromScale(1, 1))
			S.padding(world, items, Collections.EDGE, Collections.EDGE)
			local grid = S.create(world, "UIGridLayout", "UIGridLayout", items, {
				CellSize = UDim2.fromOffset(Collections.SLOT, Collections.SLOT),
				CellPadding = UDim2.fromOffset(Collections.GAP, Collections.GAP),
				FillDirectionMaxCells = columns,
				SortOrder = world.types.Enum.SortOrder.LayoutOrder,
			})
			local function fit()
				local window = S.window(world, root)
				local width = math.floor((window - 2 * Collections.EDGE - Collections.GAP * (columns - 1)) / columns)
				if width > 0 then grid.CellSize = UDim2.fromOffset(width, Collections.SLOT) end
			end
			root:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(fit)
			fit()
			local plates: { S.Node } = {}
			local function choose(index: number)
				if index ~= current then
					plates[current]:RemoveTag(Theme.tags.selected)
					current = index
					plates[current]:AddTag(Theme.tags.selected)
				end
			end
			for i = 1, Collections.INVENTORY_SLOTS do
				local plate = S.create(world, "Frame", tostring(i), items)
				plate.LayoutOrder = i
				plate:AddTag(Collections.TAGS.row)
				if i == current then plate:AddTag(Theme.tags.selected) end
				local hit = S.hit(world, "RowHit", plate, true, UDim2.fromScale(1, 1))
				hit.Activated:Connect(function() choose(i) end)
				plates[i], targets[i] = plate, hit
				labels[i] = label(world, plate, "Slot" .. i, `Item {i}`, true)
			end
			release = Collections.gridNavigation(world, screen, root, targets, columns)
		end)
		local root = S.find(world, "Inventory")
		if lane == "facet" then
			local found = Collections.named(root, "^Slot%d+$")
			for i = 1, Collections.INVENTORY_SLOTS do
				local slot = world.node(assert(found["Slot" .. i], "a VirtualGrid cell did not render"))
				labels[i] = slot
				local row = assert(slot.Parent, "a VirtualGrid cell has no row")
				targets[i] = world.node(assert(row:FindFirstChild "RowHit", "a VirtualGrid cell has no browse stop"))
			end
		end
		world.pin(root, 640, 480)
		local mouse = { UserInputType = world.types.Enum.UserInputType.MouseButton1 }
		return {
			step = function(index: number)
				expected = index % Collections.INVENTORY_SLOTS + 1
				world.fire(targets[expected], "Activated", mouse, 1)
			end,
			snapshot = function()
				if S.simulated(world) then S.settle(world, Theme.paint.normal) end
				local key = current
				if lane == "facet" then
					local keys = 0
					for id in assert(selected):peek() do
						key = id
						keys += 1
					end
					assert(keys == 1, "inventory must hold one selected key")
				end
				local found = Collections.named(root, "^Slot%d+$")
				local paint = S.rgb(world, Theme.color(world, "controlSelected"))
				local active: { string } = {}
				for i = 1, Collections.INVENTORY_SLOTS do
					local slot = labels[i]
					assert(found["Slot" .. i] == slot, "inventory replaced a retained label")
					local plate = assert(slot.Parent, "inventory detached a retained label")
					assert(targets[i].Parent == plate, "inventory replaced a retained activation target")
					if S.rgb(world, world.node(plate):GetStyled "BackgroundColor3") == paint then
						table.insert(active, tostring(i))
					end
				end
				assert(#active == 1 and active[1] == tostring(key), "inventory must show one selected slot")
				assert(key == expected, "inventory input did not select the requested slot")
				local watched: { number } = {}
				for _, slot in { 1, key - 1, key, key + 1, Collections.INVENTORY_SLOTS } do
					if slot >= 1 and slot <= Collections.INVENTORY_SLOTS and not table.find(watched, slot) then
						table.insert(watched, slot)
					end
				end
				table.sort(watched)
				local names = { "Inventory", "Items" }
				for _, slot in watched do
					table.insert(names, "Slot" .. slot)
				end
				local rows = {
					`{key}:{tostring(labels[key].Text)}:{table.concat(active, ",")}`,
					S.observe(world, names),
					Collections.canvas(world, "Inventory", true),
				}
				for _, slot in watched do
					table.insert(rows, S.facts(world, `Plate{slot}`, labels[slot].Parent))
					table.insert(rows, S.facts(world, `Hit{slot}`, targets[slot]))
				end
				return table.concat(rows, "\n")
			end,
			stop = function()
				release()
				stop()
			end,
		}
	end,
})

table.insert(workloads, {
	id = "shop-filter-200",
	iterations = 10,
	what = "Edit a native TextBox with ten queries, including empty and no match; retain the 200 catalog rows and set their visibility.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local query = S.model(world, lane, "")
		local queries = { "1", "20", "Item", "99", "missing", "2", "10", "50", "200", "" }
		local items: { S.Node } = {}
		local function matches(text: string, value: string): boolean return string.find(text, value, 1, true) ~= nil end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local children: { Types.Node } =
				{ UI.TextInput "Filter" { value = assert(query), placeholder = "Filter items" } }
			for i = 1, 200 do
				local text = `Item {i}`
				table.insert(
					children,
					UI.Button("Item" .. i) {
						label = text,
						onActivate = function() end,
						Visible = function(use: Types.Use) return matches(text, use(assert(query))) end,
					}
				)
			end
			return UI.ScrollView "Shop" {
				gap = Collections.GAP,
				Size = world.types.UDim2.fromOffset(640, 480),
				table.unpack(children),
			}
		end, function(screen, styles)
			local Enum = world.types.Enum
			Theme.fields(world, styles)
			local scroll = Collections.scrollView(world, screen, "Shop", false)
			local input = S.create(world, "TextBox", "Filter", scroll, {
				Text = "",
				PlaceholderText = "Filter items",
				Size = world.types.UDim2.new(1, 0, 0, Collections.SLOT),
				ClearTextOnFocus = false,
				TextXAlignment = Enum.TextXAlignment.Left,
				Selectable = true,
			})
			input.LayoutOrder = 1
			S.tag(input, Theme.tags.text, Theme.tags.body, Theme.tags.field)
			S.padding(world, input, Theme.fieldInset.x, Theme.fieldInset.y)
			local value = ""
			local before = ""
			local editing = false
			local shown: { [number]: boolean } = {}
			local function apply(next: string)
				value = next
				for i, item in items do
					local visible = matches(`Item {i}`, value)
					if shown[i] ~= visible then
						shown[i] = visible
						item.Visible = visible
					end
				end
			end
			local events = Collections.field(input)
			local contexts: { S.Node } = {}
			local function edit(active: boolean)
				editing = active
				for _, context in contexts do
					context.Enabled = active
				end
			end
			local function cancel()
				if editing then
					edit(false)
					input.Text = before
					apply(before)
					if events:IsFocused() then input:ReleaseFocus() end
				end
			end
			contexts[1], contexts[2] = S.editing(world, screen, cancel)
			edit(false)
			events.Focused:Connect(function()
				if not editing then
					before = value
					edit(true)
				end
			end)
			events.FocusLost:Connect(function(_entered: boolean, pressed: unknown)
				local key = if type(pressed) == "table" or type(pressed) == "userdata"
					then Collections.keyCode(pressed)
					else nil
				if key == Enum.KeyCode.Escape or key == Enum.KeyCode.ButtonB then
					cancel()
				else
					edit(false)
				end
			end)
			input:GetPropertyChangedSignal("Text"):Connect(function()
				local text = input.Text
				if editing and type(text) == "string" and text ~= value then apply(text) end
			end)
			for i = 1, 200 do
				local item = S.button(world, scroll, "Item" .. i, `Item {i}`, function() end)
				item.LayoutOrder = i + 1
				table.insert(items, item)
			end
		end)
		if lane == "facet" then
			local found = Collections.named(S.find(world, "Shop"), "^Item%d+$")
			for i = 1, 200 do
				items[i] = world.node(assert(found["Item" .. i], "missing catalog row"))
			end
		end
		return {
			step = function(index: number)
				S.fire(world, "Filter", "Focused")
				S.find(world, "Filter").Text = queries[index]
				world.frame()
			end,
			snapshot = function()
				if S.simulated(world) then S.settle(world, Theme.paint.normal) end
				local rows = { tostring(S.find(world, "Filter").Text) }
				local visible: { string } = {}
				for i, item in items do
					if item.Visible ~= false then
						table.insert(rows, `Item {i}`)
						table.insert(visible, "Item" .. i)
					end
				end
				local names = { "Shop", "Filter", "Item1", "Item2", "Item200" }
				if #visible > 0 then
					table.insert(names, visible[1])
					table.insert(names, visible[#visible])
				end
				table.insert(rows, S.observe(world, names))
				table.insert(rows, Collections.canvas(world, "Shop", true))
				return table.concat(rows, "\n")
			end,
			stop = stop,
		}
	end,
})

return workloads
