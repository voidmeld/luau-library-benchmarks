--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Collections = require "./collections"
local label = Collections.label
local collection = Collections.collection
local card = Collections.card
type Pooled = Collections.Pooled
table.insert(workloads, {
	id = "virtual-scroll-2000",
	iterations = 15,
	what = "Scroll a fixed 40-pixel row window down in 796-pixel steps; the plain lane keeps a small reusable row pool.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local total = 2000
		local height = 400
		local data: { string } = {}
		for i = 1, total do
			table.insert(data, `Row {i}`)
		end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local spec: Types.KeyedCollectionSpec<string, string> = {
				from = data,
				key = function(item: string) return item end,
				itemSize = Collections.ROW,
				measure = false,
				overscan = Collections.OVERSCAN,
				Size = world.types.UDim2.fromOffset(640, height),
				render = function(current: Types.ReadOnlyValue<string>) return UI.Text { text = current } end,
			}
			return UI.VirtualList "Rows"(spec)
		end, function(screen)
			local UDim2 = world.types.UDim2
			local scroll = collection(world, screen, "Rows", 640, height)
			scroll.CanvasSize = UDim2.fromOffset(0, total * Collections.ROW)
			local items = S.blank(world, "Items", scroll, UDim2.fromScale(1, 1))
			local pool: { Pooled } = {}
			for _ = 1, math.ceil(height / Collections.ROW) + 1 + 2 * Collections.OVERSCAN do
				local row = S.blank(world, "Row", items, UDim2.new(1, 0, 0, Collections.ROW))
				row.Visible = false
				table.insert(pool, { row = row, label = label(world, row, "TextLabel", "", true), index = 0 })
			end
			local function place()
				local _, window = S.window(world, scroll)
				local offset = S.vector2(world, scroll.CanvasPosition).Y
				local first, last = 1, 0
				if window > 0 then
					first = math.max(1, math.floor(offset / Collections.ROW) + 1 - Collections.OVERSCAN)
					last = math.min(total, math.ceil((offset + window) / Collections.ROW) + Collections.OVERSCAN)
				end
				for _, entry in pool do
					if entry.index < first or entry.index > last then entry.index = 0 end
				end
				for index = first, last do
					local entry = pool[(index - 1) % #pool + 1]
					if entry.index ~= index then
						entry.index = index
						entry.row.Name = data[index]
						entry.row.LayoutOrder = index
						entry.row.Position = UDim2.fromOffset(0, (index - 1) * Collections.ROW)
						entry.label.Text = data[index]
					end
				end
				for _, entry in pool do
					entry.row.Visible = entry.index ~= 0
				end
			end
			scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(place)
			scroll:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(place)
			place()
		end)
		local scroll = S.find(world, "Rows")
		world.pin(scroll, 640, height)
		return {
			step = function(index: number)
				scroll.CanvasPosition = world.types.Vector2.new(0, math.floor(index * 79600 / 100))
				world.frame()
			end,
			snapshot = function()
				if S.simulated(world) then S.settle(world, Theme.paint.normal) end
				local offset = S.vector2(world, scroll.CanvasPosition).Y
				local first = math.max(1, math.floor(offset / Collections.ROW) + 1 - Collections.OVERSCAN)
				local last = math.min(total, math.ceil((offset + height) / Collections.ROW) + Collections.OVERSCAN)
				local top = S.find(world, data[first])
				return table.concat({
					Collections.canvas(world, "Rows", true),
					Collections.lines(world, scroll),
					S.observe(world, { "Rows", "Items", data[first], data[last] }),
					(string.gsub(
						S.facts(world, data[first] .. ".Text", top:FindFirstChildWhichIsA("TextLabel", true)),
						if S.simulated(world) then "$^" else " at=.*$",
						""
					)),
				}, "\n")
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "chat-append-250",
	iterations = 250,
	what = "Append 250 keyed messages; remove the oldest when the log exceeds 100 rows.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local initial: { number } = {}
		local messages = S.model(world, lane, initial)
		local plainRows: { S.Node } = {}
		local chat: S.Node? = nil
		local latest = 0
		local stop = S.mount(world, lane, function()
			local UI, Compose = world.UI, world.Compose
			return UI.ScrollView "Chat" {
				gap = Collections.GAP,
				Size = world.types.UDim2.fromOffset(640, 480),
				Compose.keyed {
					from = assert(messages),
					key = function(id: number) return id end,
					render = function(current: Types.ReadOnlyValue<number>)
						return UI.Text("Message" .. current:peek()) {
							text = function(use: Types.Use) return `Player: message {use(current)}` end,
						}
					end,
				},
			}
		end, function(screen) chat = Collections.scrollView(world, screen, "Chat", true) end)
		return {
			step = function(index: number)
				latest = index
				if lane == "facet" then
					local nextRows = table.clone(assert(messages):peek())
					table.insert(nextRows, index)
					if #nextRows > 100 then table.remove(nextRows, 1) end
					assert(messages):set(nextRows)
				else
					local row = label(world, assert(chat), "Message" .. index, `Player: message {index}`, true)
					row.LayoutOrder = index
					table.insert(plainRows, row)
					if #plainRows > 100 then assert(table.remove(plainRows, 1)):Destroy() end
				end
			end,
			snapshot = function()
				if S.simulated(world) then S.settle(world, Theme.paint.normal) end
				local names = { "Chat" }
				if latest > 0 then
					table.insert(names, "Message" .. math.max(1, latest - 99))
					table.insert(names, "Message" .. latest)
				end
				return table.concat({
					Collections.canvas(world, "Chat", true),
					Collections.lines(world, S.find(world, "Chat")),
					S.observe(world, names),
				}, "\n")
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "card-collection-60",
	iterations = 1,
	what = "Mount 60 cards with the same artwork, item title and price caption; theme setup is excluded.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local cards: S.Node? = nil
		local unmount: () -> () = function() end
		local stop = S.mount(world, lane, function() return world.Host.Folder { Name = "Stage" } end, function() end)
		local screen = S.find(world, "Comparison")
		return {
			step = function()
				if lane == "facet" then
					local UI = world.UI
					unmount = world.runtime.mount(function()
						return UI.provide(function()
							local children: { Types.Node } = {}
							for i = 1, 60 do
								table.insert(
									children,
									UI.Card("Card" .. i) {
										title = `Kart {i}`,
										caption = `{i * 10} coins`,
										image = Collections.ARTWORK,
									}
								)
							end
							return UI.Grid "Cards" {
								columns = 6,
								gap = Collections.GAP,
								cellHeight = Collections.CARD_CELL,
								table.unpack(children),
							}
						end)
					end, screen)
				else
					local root = S.grid(world, screen, "Cards", 6, Collections.GAP)
					local layout = assert(root:FindFirstChildWhichIsA "UIGridLayout")
					layout.CellSize =
						world.types.UDim2.new(1 / 6, -math.ceil(Collections.GAP * 5 / 6), 0, Collections.CARD_CELL)
					for i = 1, 60 do
						card(world, root, "Card" .. i, `Kart {i}`, `{i * 10} coins`, Collections.ARTWORK)
					end
					cards = root
				end
			end,
			snapshot = function()
				if S.simulated(world) then S.settle(world, Theme.paint.normal) end
				if world.target:FindFirstChild("Cards", true) == nil then return "unmounted" end
				local rows: { string } = {}
				for i = 1, 60 do
					local node = S.find(world, "Card" .. i)
					table.insert(
						rows,
						tostring(assert(node:FindFirstChild("Title", true)).Text)
							.. ":"
							.. tostring(assert(node:FindFirstChild("Caption", true)).Text)
							.. ":"
							.. tostring(assert(node:FindFirstChild("Artwork", true)).Image)
					)
				end
				table.insert(rows, S.observe(world, { "Cards", "Card1", "Card6", "Card7", "Card60" }))
				table.insert(rows, Collections.cardFacts(world, "Card1"))
				table.insert(rows, Collections.cardFacts(world, "Card60"))
				return table.concat(rows, "\n")
			end,
			stop = function()
				unmount()
				if cards then cards:Destroy() end
				stop()
			end,
		}
	end,
})

table.insert(workloads, {
	id = "mixed-scroll-300",
	iterations = 50,
	what = "Scroll 300 retained mixed rows: 100 text rows, 100 action buttons and 100 text cards.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local children: { Types.Node } = {}
			for i = 1, 300 do
				local name, text = "Row" .. i, `Row {i}`
				if i % 3 == 0 then
					table.insert(children, UI.Card(name) { title = text })
				elseif i % 3 == 1 then
					table.insert(children, UI.Text(name) { text = text })
				else
					table.insert(children, UI.Button(name) { label = text, onActivate = function() end })
				end
			end
			return UI.ScrollView "Mixed" {
				gap = Collections.GAP,
				Size = world.types.UDim2.fromOffset(640, 480),
				table.unpack(children),
			}
		end, function(screen, sheet)
			Collections.cardRules(world, sheet)
			local root = Collections.scrollView(world, screen, "Mixed", false)
			for i = 1, 300 do
				local name, text = "Row" .. i, `Row {i}`
				local row = if i % 3 == 0
					then card(world, root, name, text)
					elseif i % 3 == 1 then label(world, root, name, text, false)
					else S.button(world, root, name, text, function() end)
				row.LayoutOrder = i
			end
		end)
		local root = S.find(world, "Mixed")
		return {
			step = function(index: number)
				root.CanvasPosition = world.types.Vector2.new(0, index * 100)
				world.frame()
			end,
			snapshot = function()
				if S.simulated(world) then S.settle(world, Theme.paint.normal) end
				local found = Collections.named(root, "^Row%d+$")
				local origin = S.vector2(world, root.AbsolutePosition).Y
				local _, window = S.window(world, root)
				local rows: { string } = {}
				local visible: { string } = {}
				for i = 1, 300 do
					local node = world.node(assert(found["Row" .. i], "mixed scroll lost a retained row"))
					table.insert(
						rows,
						tostring(if i % 3 == 0 then assert(node:FindFirstChild("Title", true)).Text else node.Text)
					)
					local at, size = S.vector2(world, node.AbsolutePosition).Y, S.vector2(world, node.AbsoluteSize).Y
					if at + size > origin and at < origin + window then
						table.insert(visible, `Row{i}@{S.number(at - origin, 0)}`)
					end
				end
				table.insert(rows, Collections.canvas(world, "Mixed", false))
				table.insert(rows, "onscreen=" .. table.concat(visible, ","))
				local names = { "Mixed", "Row1", "Row2", "Row3" }
				if #visible > 0 then
					table.insert(names, (string.match(visible[1], "^[^@]+") or ""))
					table.insert(names, (string.match(visible[#visible], "^[^@]+") or ""))
				end
				table.insert(rows, S.observe(world, names))
				table.insert(rows, Collections.cardFacts(world, "Row3"))
				return table.concat(rows, "\n")
			end,
			stop = stop,
		}
	end,
})

return workloads
