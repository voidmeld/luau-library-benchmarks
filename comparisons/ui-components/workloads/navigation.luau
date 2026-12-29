--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Surfaces = require "./surfaces"
local child = Surfaces.child
type Node = S.Node
table.insert(workloads, {
	id = "navigation-5-6-cycles",
	iterations = 60,
	what = "Push five child pages, then select and activate each page's Back button to pop it, 6 times. Both lanes keep covered pages, show a 44-pixel bar with the destination title (left on the root, centred on child pages) and a Back button with a chevron and label, bind Escape and ButtonB to back, and move focus into the page that becomes top; the root has no Back action.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local initial: { Types.NavigationEntry<number> } = {}
		local path = S.model(world, lane, initial)
		local depth = 0
		local pages: { Node } = {}
		local remembered: { [Node]: Node } = {}
		local root: Node? = nil
		local back: Node? = nil
		local release: (() -> ())? = nil
		local UDim, UDim2, Enum = world.types.UDim, world.types.UDim2, world.types.Enum
		local plainPop: () -> ()
		local function landing(page: Node): Node?
			local destination = child(world, page, "Destination")
			return (if destination then Surfaces.firstSelectable(world, destination) else nil)
				or Surfaces.firstSelectable(world, page)
		end
		local function focusTop(fromInside: boolean, pushed: boolean)
			local gui = world.guiService
			if gui == nil then return end
			if not (fromInside or Surfaces.selecting(world) or (pushed and gui.SelectedObject ~= nil)) then return end
			local page = pages[#pages]
			local recalled = remembered[page]
			local usable = recalled ~= nil
				and recalled.Parent ~= nil
				and recalled.Visible == true
				and recalled.Selectable == true
				and recalled.Interactable ~= false
			local target = if usable then recalled else landing(page)
			if target ~= nil or fromInside then gui.SelectedObject = target end
		end
		local function plainPush(level: number)
			local stackRoot = assert(root)
			local fromInside = Surfaces.inside(S.selected(world), stackRoot)
			local covered = pages[#pages]
			if covered then
				covered.Visible = false
				covered.Interactable = false
			end
			local page = S.blank(world, if level == 0 then "Home" else "Details", nil, UDim2.fromScale(1, 1))
			local bar = S.blank(world, "NavigationBar", page, UDim2.new(1, 0, 0, Surfaces.NAV_BAR))
			local title = S.text(
				world,
				bar,
				"Title",
				if level == 0 then "Home" else "Details",
				nil,
				if level == 0 then "title" else "heading"
			)
			title.Size = UDim2.fromScale(1, 1)
			title.AutomaticSize = Enum.AutomaticSize.Y
			title.TextXAlignment = if level == 0 then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
			title.TextTruncate = Enum.TextTruncate.AtEnd
			local inset = S.create(world, "UIPadding", "UIPadding", title)
			inset.PaddingLeft, inset.PaddingRight = UDim.new(0, 12), UDim.new(0, 12)
			if level > 0 then
				local button = S.button(world, bar, "Back", "", function() plainPop() end)
				button:AddTag "pl-utility"
				button.AnchorPoint = world.types.Vector2.new(0, 0.5)
				button.Position = UDim2.fromScale(0, 0.5)
				local row = S.create(world, "Frame", "Content", button, {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.fromScale(1, 1),
					AutomaticSize = Enum.AutomaticSize.XY,
				})
				local flow = S.create(world, "UIListLayout", "UIListLayout", row, {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 2),
				})
				flow.VerticalAlignment = Enum.VerticalAlignment.Center
				Surfaces.glyph(world, row, { { { 0.6, 0.22 }, { 0.34, 0.5 }, { 0.6, 0.78 } } }).LayoutOrder = 1
				S.text(world, row, "Title", "Back", nil, "control").LayoutOrder = 2
			end
			local destination = S.blank(world, "Destination", page, UDim2.new(1, 0, 1, -Surfaces.NAV_BAR))
			destination.Position = UDim2.fromOffset(0, Surfaces.NAV_BAR)
			S.fill(world, S.text(world, destination, "PageText" .. level, `Destination {level}`))
			page.Parent = stackRoot
			table.insert(pages, page)
			assert(back).Enabled = #pages > 1
			if level > 0 then focusTop(fromInside, true) end
		end
		plainPop = function()
			if #pages <= 1 then return end
			local fromInside = Surfaces.inside(S.selected(world), assert(root))
			local top = assert(table.remove(pages))
			remembered[top] = nil
			top:Destroy()
			local page = pages[#pages]
			page.Visible = true
			page.Interactable = true
			assert(back).Enabled = #pages > 1
			focusTop(fromInside, false)
		end
		local destinations: { [string]: Types.NavigationDestination<number> } = {
			level = {
				title = "Details",
				content = function(entry: { value: number }?)
					assert(entry and entry.value)
					return world.UI.Text("PageText" .. entry.value) { text = `Destination {entry.value}` }
				end,
			},
		}
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			return UI.NavigationStack "Navigation" {
				path = assert(path),
				root = {
					title = "Home",
					content = function() return UI.Text "PageText0" { text = "Destination 0" } end,
				},
				destinations = destinations,
				transition = false,
			}
		end, function(screen, sheet)
			Surfaces.iconRules(world, sheet)
			Theme.utility(world, sheet, "pl-utility")
			root = S.blank(world, "Navigation", screen, UDim2.fromScale(1, 1))
			back =
				S.action(world, screen, "NavigationBack", 1000, { Enum.KeyCode.Escape, Enum.KeyCode.ButtonB }, plainPop)
			local gui = world.guiService
			if gui then
				local connection = gui:GetPropertyChangedSignal("SelectedObject"):Connect(function()
					local page = pages[#pages]
					local focused = S.selected(world)
					if page and focused and Surfaces.inside(focused, page) then remembered[page] = focused end
				end)
				release = function() connection:Disconnect() end
			end
			plainPush(0)
		end)
		local function topPage(): Node?
			local found: Node? = nil
			for _, page in S.find(world, "Navigation"):GetChildren() do
				if page:IsA "GuiObject" and page.Visible == true then found = world.node(page) end
			end
			return found
		end
		local function topBack(): Node
			local bar = child(world, topPage(), "NavigationBar")
			return assert(child(world, bar, "Back"), "the top page has no Back button")
		end
		local function barFacts(): string
			local bar = child(world, topPage(), "NavigationBar")
			local button = child(world, bar, "Back")
			local content = child(world, button, "Content")
			return table.concat({
				Surfaces.facts(world, "Bar", bar),
				Surfaces.facts(world, "Title", child(world, bar, "Title")),
				Surfaces.facts(world, "Back", button),
				Surfaces.facts(world, "BackIcon", child(world, content, "LeadingIcon")),
				Surfaces.facts(world, "BackLabel", child(world, content, "Title")),
			}, "\n")
		end
		return {
			step = function(index: number)
				local phase = (index - 1) % 10
				if phase < 5 then
					depth += 1
					if lane == "facet" then
						local nextPath = table.clone(assert(path):peek())
						table.insert(nextPath, { id = "level", value = depth })
						assert(path):set(nextPath)
					else
						plainPush(depth)
					end
				else
					local target = topBack()
					local gui = world.guiService
					if gui then gui.SelectedObject = target end
					world.fire(target, "Activated")
					depth -= 1
				end
				world.frame()
				if not S.simulated(world) then
					for _ = 1, 60 do
						local page = topPage()
						local bar = child(world, page, "NavigationBar")
						if
							child(world, page, "PageText" .. depth, true) ~= nil
							and (depth == 0 or child(world, bar, "Back") ~= nil)
						then
							break
						end
						world.frame()
					end
				end
			end,
			snapshot = function()
				local count = if lane == "facet" then #assert(path):peek() else #pages - 1
				assert(count == depth, "navigation input did not reach the requested depth")
				return `{S.find(world, "PageText" .. depth).Text}:{Surfaces.labels(world, "Destination ")}\n{barFacts()}\n{S.observe(
					world,
					{ "Navigation", "PageText" .. depth }
				)}`
			end,
			stop = function()
				if release then release() end
				stop()
			end,
		}
	end,
})

return workloads
