--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Screens = require "./screens"
type FrameProps = Types.Props
table.insert(workloads, {
	id = "theme-swap-200",
	iterations = 4,
	what = "Swap the content colour on 200 themed buttons and back. Each swap is checked mid-transition and after the theme paint transition settles. Facet updates its theme source; plain sets one colour attribute on its theme StyleSheet.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local first: Types.ThemePackage? = nil
		local second: Types.ThemePackage? = nil
		local theme: Types.Value<Types.ThemePackage>? = nil
		local UI: Types.Controls? = nil
		local alternate = world.types.Color3.new(0.8, 0.9, 1)
		if lane == "facet" then
			local initial, changed = world.Facet.themes.neutralPackage(), world.Facet.themes.neutralPackage()
			changed.style.themes[1].colors.content = { r = 0.8, g = 0.9, b = 1 }
			local function freeze(value: unknown)
				if type(value) == "table" then
					if not table.isfrozen(value) then
						for key, child in value do
							freeze(key)
							freeze(child)
						end
						table.freeze(value)
					end
				end
			end
			freeze(initial)
			freeze(changed)
			first, second = initial, changed
			theme = S.model(world, lane, initial)
			UI = world.Facet.controls(world.runtime, { types = world.types, theme = assert(theme) })
		end
		local sheet: Types.Node? = nil
		local stop = S.mount(world, lane, function()
			local Compose, Host, controls = world.Compose, world.Host, assert(UI)
			local children: { Types.Node } = {}
			for i = 1, 200 do
				table.insert(
					children,
					controls.Button("Themed" .. i) { label = `Action {i}`, onActivate = function() end }
				)
			end
			sheet = world.Facet.themes.createStyleSheet(world.runtime, assert(theme), { types = world.types })
			local content: { Types.Child } = {
				sheet,
				Host.StyleLink { StyleSheet = Compose.static(sheet) },
				controls.Grid "Controls" { columns = 10, gap = 8, table.unpack(children) },
			}
			local props: FrameProps = {
				Name = "ThemedScreen",
				Size = world.types.UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				table.unpack(content),
			}
			return Host.Frame(props)
		end, function(screen, styles)
			sheet = styles
			local root = S.grid(world, screen, "Controls", 10)
			for i = 1, 200 do
				S.button(world, root, "Themed" .. i, `Action {i}`, function() end)
			end
		end, true)
		return {
			step = function(index: number)
				if index % 2 == 0 then
					world.frame(0.4)
					return
				end
				local changed = index % 4 == 1
				if lane == "facet" then
					assert(theme):set(assert(if changed then second else first))
				else
					assert(sheet):SetAttribute("content", if changed then alternate else Theme.color(world, "content"))
				end
				world.frame(0.1)
			end,
			snapshot = function()
				local attribute = if lane == "facet" then "FacetColor_content" else "content"
				local content = S.rgb(world, assert(sheet):GetAttribute(attribute))
				local lines: { string } = { `content={content}` }
				local names: { string } = { "Controls" }
				for _, name in { "Themed1", "Themed2", "Themed11", "Themed100", "Themed200" } do
					if S.rgb(world, S.find(world, name):GetStyled "TextColor3") == content then
						table.insert(names, name)
					else
						table.insert(lines, `{name}: ink in transition`)
					end
				end
				table.insert(lines, S.observe(world, names))
				return table.concat(lines, "\n")
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "heavy-screen-20-cycles",
	iterations = 20,
	what = "Close a scrolling screen of 200 actions and 200 text rows and open a fresh one, 20 times, inside one themed ScreenGui. Each lifetime is laid out for one frame. The theme StyleSheet stays mounted.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local initial: { number } = { 0 }
		local lifetime = S.model(world, lane, initial)
		local completed = 0
		local host: S.Node? = nil
		local current: S.Node? = nil
		local seen: S.Node? = nil
		local function build(screen: S.Node): S.Node
			local Enum, UDim2 = world.types.Enum, world.types.UDim2
			local root = S.create(world, "ScrollingFrame", "Heavy", nil, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.fromOffset(640, 480),
				CanvasSize = UDim2.fromOffset(0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ScrollingDirection = Enum.ScrollingDirection.Y,
			})
			root.Selectable = false
			root.Active = true
			S.create(world, "UIListLayout", "Layout", root, {
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = world.types.UDim.new(0, 8),
			})
			for i = 1, 200 do
				S.button(world, root, "Action" .. i, `Action {i}`, function() end).LayoutOrder = 2 * i - 1
				S.fill(world, S.text(world, root, "Detail" .. i, `Detail {i}`)).LayoutOrder = 2 * i
			end
			root.Parent = screen
			return root
		end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local spec: Types.KeyedCollectionSpec<number, number> = {
				from = assert(lifetime),
				key = function(cycle: number) return cycle end,
				render = function()
					local children: { Types.Node } = {}
					for i = 1, 200 do
						table.insert(
							children,
							UI.Button("Action" .. i) { label = `Action {i}`, onActivate = function() end }
						)
						table.insert(children, UI.Text("Detail" .. i) { text = `Detail {i}` })
					end
					return UI.ScrollView "Heavy" {
						gap = 8,
						Size = world.types.UDim2.fromOffset(640, 480),
						table.unpack(children),
					}
				end,
			}
			return Screens.keyed(world.Compose.keyed(spec))
		end, function(screen)
			host = screen
			current = build(screen)
		end)
		return {
			step = function(index: number)
				if lane == "facet" then
					local next: { number } = { index }
					assert(lifetime):set(next)
				else
					assert(current):Destroy()
					current = build(assert(host))
				end
				completed = index
				world.frame()
			end,
			snapshot = function()
				local heavy = S.find(world, "Heavy")
				local screen = assert(heavy.Parent)
				local open = 0
				for _, child in screen:GetChildren() do
					if child.Name == "Heavy" then
						open += 1
					end
				end
				local previous = seen
				local fresh = previous ~= heavy
				local released = previous == nil or previous.Parent == nil
				seen = heavy
				return table.concat({
					`lifetime={completed} open={open} fresh={fresh} released={released} content={#heavy:GetDescendants() >= 400}`,
					Screens.canvas(world, "Heavy"),
					S.observe(world, {
						"Heavy",
						"Action1",
						"Detail1",
						"Action2",
						"Detail100",
						"Action200",
						"Detail200",
					}),
				}, "\n")
			end,
			stop = stop,
		}
	end,
})

return workloads
