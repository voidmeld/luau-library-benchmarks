--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Surfaces = require "./surfaces"
type Node = S.Node
type Toast = Surfaces.Toast
table.insert(workloads, {
	id = "toast-stream-4",
	iterations = 8,
	what = "Show 4 one-shot result toasts with a shared expiry parameter (four seconds headless, 0.05 seconds Studio). Both lanes stack toasts at the top of the overlay, show at most three and queue up to eight, slide each in with the theme present easing while fading it linearly, and fade only under reduced motion.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local duration = world.toastDuration or 4
		local motion = S.motion(world, lane)
		local initial: { number } = {}
		local messages = S.model(world, lane, initial)
		local layer: Node? = nil
		local stack: Node? = nil
		local queue: { Toast } = {}
		local visible: { Toast } = {}
		local sequence = 0
		local stopClock: (() -> ())? = nil
		local UDim, UDim2, Vector2 = world.types.UDim, world.types.UDim2, world.types.Vector2
		local function stackFor(): Node
			local existing = stack
			if existing then return existing end
			local made = S.blank(world, "ToastStack", nil, UDim2.new(1, -32, 1, 0))
			made.AnchorPoint = Vector2.new(0.5, 0)
			made.Position = UDim2.fromScale(0.5, 0)
			made.ZIndex = Surfaces.TOAST.z
			local padding = S.create(world, "UIPadding", "UIPadding", made)
			padding.PaddingTop, padding.PaddingBottom =
				UDim.new(0, Surfaces.TOAST.margin), UDim.new(0, Surfaces.TOAST.margin)
			local layout = S.create(world, "UIListLayout", "UIListLayout", made, {
				SortOrder = world.types.Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, Surfaces.TOAST.gap),
			})
			layout.HorizontalAlignment = world.types.Enum.HorizontalAlignment.Center
			made.Parent = assert(layer)
			stack = made
			return made
		end
		local function present(fade: Node, slide: Node, entering: boolean, done: (() -> ())?)
			local goal = if entering then 0 else 1
			if S.reduced(world) then
				slide.Value = 1
				S.animate(world, fade, Theme.motion.reducedFade, "outQuad", { GroupTransparency = goal }, done)
				return
			end
			local seconds = if entering then motion.toast.enter else motion.toast.exit
			S.animate(world, fade, seconds, "linear", { GroupTransparency = goal }, done)
			S.animate(world, slide, seconds, motion.present, { Value = 1 - goal })
		end
		local tick: (number) -> ()
		local function show(toast: Toast)
			local slot = S.create(world, "Frame", "ToastSlot", nil, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = world.types.Enum.AutomaticSize.Y,
			})
			slot.LayoutOrder = toast.id
			local row = S.create(world, "Frame", "ToastRow", slot, {
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = world.types.Enum.AutomaticSize.Y,
			})
			row.ZIndex = Surfaces.TOAST.z
			row.Active = false
			row.Interactable = false
			row:AddTag "pl-toast"
			local paint = S.create(world, "UIGradient", "FadePaint", row)
			local outline = S.create(world, "UIStroke", "Outline", row)
			outline:AddTag "pl-toast-outline"
			local outlinePaint = S.create(world, "UIGradient", "FadePaint", outline)
			local fade = S.create(world, "CanvasGroup", "Fade", row, {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = world.types.Enum.AutomaticSize.Y,
			})
			local function dim()
				local amount = fade.GroupTransparency
				if type(amount) == "number" then
					local sequence = world.types.NumberSequence.new(amount)
					paint.Transparency, outlinePaint.Transparency = sequence, sequence
				end
			end
			fade.GroupTransparency = 1
			dim()
			fade:GetPropertyChangedSignal("GroupTransparency"):Connect(dim)
			local slide = S.create(world, "NumberValue", "Slide", row)
			local function follow()
				local amount = slide.Value
				if type(amount) == "number" then
					row.AnchorPoint = Vector2.new(0, 1 - amount)
					row.Position = UDim2.new(0, 0, 0, -(1 - amount) * Surfaces.TOAST.margin)
				end
			end
			slide.Value = 0
			follow()
			slide:GetPropertyChangedSignal("Value"):Connect(follow)
			local message = S.fill(world, S.text(world, fade, "Message", toast.message))
			message.TextWrapped = true
			message.LayoutOrder = 1
			slot.Parent = stackFor()
			toast.slot, toast.fade, toast.slide, toast.remaining = slot, fade, slide, duration
			table.insert(visible, toast)
			if stopClock == nil then
				local connection = world.heartbeat:Connect(tick)
				stopClock = function() connection:Disconnect() end
			end
			present(fade, slide, true)
		end
		local function pump()
			while #visible < Surfaces.TOAST.visible and #queue > 0 do
				show(assert(table.remove(queue, 1)))
			end
		end
		local function dismiss(toast: Toast)
			table.remove(visible, assert(table.find(visible, toast)))
			local slot, fade, slide = assert(toast.slot), assert(toast.fade), assert(toast.slide)
			present(fade, slide, false, function() slot:Destroy() end)
			pump()
		end
		tick = function(dt: number)
			for _, toast in table.clone(visible) do
				toast.remaining -= dt
				if toast.remaining <= 0 then dismiss(toast) end
			end
			local halt = stopClock
			if #visible == 0 and halt then
				halt()
				stopClock = nil
			end
		end
		local function push(message: string)
			sequence += 1
			table.insert(
				queue,
				{ id = sequence, message = message, slot = nil, fade = nil, slide = nil, remaining = duration }
			)
			while #queue > Surfaces.TOAST.queue do
				table.remove(queue)
			end
			pump()
		end
		local stop = S.mount(world, lane, function()
			local UI, Compose, Host = world.UI, world.Compose, world.Host
			local props: Types.Props = {
				Name = "Toasts",
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Compose.keyed {
					from = assert(messages),
					key = function(id: number) return id end,
					render = function(current: Types.ReadOnlyValue<number>)
						return UI.Toast {
							duration = duration,
							width = "fill",
							message = function(use: Types.Use) return `Reward {use(current)}` end,
						}
					end,
				},
			}
			return Host.Frame(props)
		end, function(screen, sheet)
			layer = screen
			Theme.rule(world, sheet, ".pl-toast", Theme.plate "surfaceStrong")
			Theme.rule(world, sheet, ".pl-toast::UICorner", Theme.corner(world, 8))
			Theme.rule(world, sheet, ".pl-toast::UIPadding", Theme.padding(world, 12, 8))
			Theme.rule(world, sheet, ".pl-toast-outline", {
				Color = Theme.token "hairline",
				Transparency = 0.3,
				Thickness = 1,
				ApplyStrokeMode = world.types.Enum.ApplyStrokeMode.Border,
			}, "none")
		end)
		local function opacity(): string
			local found = world.target:FindFirstChild("Message", true)
			if found == nil then return "absent" end
			local remaining = 1
			local at: Node? = world.node(found)
			while at ~= nil and at ~= world.target do
				if at:IsA "CanvasGroup" and type(at.GroupTransparency) == "number" then
					remaining *= 1 - at.GroupTransparency
				end
				local parent = at.Parent
				at = if parent then world.node(parent) else nil
			end
			return S.rounded(1 - remaining, 2)
		end
		return {
			step = function(index: number)
				if index % 2 == 1 then
					local id = math.ceil(index / 2)
					if lane == "facet" then
						assert(messages):set { id }
					else
						push(`Reward {id}`)
					end
					world.frame()
				else
					S.settle(world, duration + motion.toast.enter)
					S.settle(world, motion.toast.exit)
				end
			end,
			snapshot = function()
				local message = world.target:FindFirstChild("Message", true)
				local seen = message ~= nil and Surfaces.shown(world, world.node(message)) and opacity() ~= "1.00"
				if not seen and not S.simulated(world) then return "toast: none" end
				return `{Surfaces.labels(world, "Reward ")}\n{S.observe(world, { "ToastStack", "ToastRow", "Message" })}\nopacity={opacity()}`
			end,
			stop = function()
				local halt = stopClock
				if halt then
					halt()
					stopClock = nil
				end
				stop()
			end,
		}
	end,
})

table.insert(workloads, {
	id = "tabs-5-5-switches",
	iterations = 5,
	what = "Select a peer tab and activate it, 5 times among five tabs, keeping each visited page and its content. Both lanes centre a scrolling 44-pixel tab bar, paint the current tab and its 2-pixel underline, keep each page a selection group with a per-tab focus bookmark, and enable L1 and R1 while focus is in the bar.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local selection = S.model(world, lane, "1")
		local current: string? = nil
		local expected = "1"
		local release: (() -> ())? = nil
		local tabs: { Types.Tab } = {}
		for i = 1, 5 do
			table.insert(tabs, {
				id = tostring(i),
				label = `Tab {i}`,
				content = function() return world.UI.Text("Page" .. i) { text = `Page {i} content` } end,
			})
		end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			return UI.TabView "Tabs" {
				selection = assert(selection),
				tabs = tabs,
				placement = "topBar",
				transition = false,
			}
		end, function(screen, sheet)
			local Enum, UDim2 = world.types.Enum, world.types.UDim2
			Theme.rule(world, sheet, ".pl-tab-bar", { ScrollBarThickness = 0 })
			Theme.rule(
				world,
				sheet,
				".pl-tab",
				{ BackgroundTransparency = 1, TextColor3 = Theme.token "contentSecondary" }
			)
			Theme.rule(
				world,
				sheet,
				".pl-tab:Hover",
				{ BackgroundTransparency = 1, TextColor3 = Theme.token "content" }
			)
			Theme.rule(
				world,
				sheet,
				".pl-tab:Press",
				{ BackgroundTransparency = 1, TextColor3 = Theme.token "content" }
			)
			Theme.rule(world, sheet, ".pl-tab-current", { TextColor3 = Theme.token "content" })
			Theme.rule(world, sheet, ".pl-tab-indicator", Theme.plate "selection")
			local root = S.blank(world, "Tabs", screen, UDim2.fromScale(1, 1))
			local bar = S.create(world, "ScrollingFrame", "TabBar", root, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, Surfaces.TAB_BAR),
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.X,
				ScrollingDirection = Enum.ScrollingDirection.X,
			})
			bar.ScrollBarThickness = 0
			bar.ZIndex = 2
			bar.SelectionGroup = true
			bar:AddTag "pl-tab-bar"
			local strip = S.stack(world, bar, "Strip", true, { gap = 4 })
			strip.Size = UDim2.fromScale(1, 1)
			strip.AutomaticSize = Enum.AutomaticSize.X
			local flow = assert(Surfaces.child(world, strip, "Layout"))
			flow.HorizontalAlignment = Enum.HorizontalAlignment.Center
			flow.VerticalAlignment = Enum.VerticalAlignment.Center
			local content = S.blank(world, "Content", root, UDim2.new(1, 0, 1, -(Surfaces.TAB_BAR + Surfaces.TAB_GAP)))
			content.Position = UDim2.fromOffset(0, Surfaces.TAB_BAR + Surfaces.TAB_GAP)
			local pages: { [string]: Node } = {}
			local buttons: { [string]: Node } = {}
			local marks: { [string]: Node } = {}
			local bookmarks: { [string]: Node } = {}
			local function select(id: string)
				if id == current then return end
				local gui = world.guiService
				local focused = S.selected(world)
				local leaving = false
				if current then
					local previous = pages[current]
					if Surfaces.inside(focused, previous) then
						leaving = true
						bookmarks[current] = assert(focused)
					end
					previous.Visible = false
					buttons[current]:RemoveTag "pl-tab-current"
					marks[current].Visible = false
				end
				current = id
				local page = pages[id]
				if page == nil then
					local made = S.blank(world, id, nil, UDim2.fromScale(1, 1))
					made.SelectionGroup = true
					S.fill(world, S.text(world, made, "Page" .. id, `Page {id} content`))
					made.Parent = content
					pages[id] = made
					page = made
				end
				local shownPage = assert(page)
				shownPage.Visible = true
				buttons[id]:AddTag "pl-tab-current"
				marks[id].Visible = true
				local bookmark = bookmarks[id]
				if gui and (leaving or (bookmark and bookmark.Parent ~= nil)) then
					local usable = bookmark ~= nil
						and Surfaces.inside(bookmark, shownPage)
						and bookmark.Visible == true
						and bookmark.Interactable ~= false
					gui.SelectedObject = if usable
						then bookmark
						else Surfaces.firstSelectable(world, shownPage) or buttons[id]
				end
			end
			for i = 1, 5 do
				local id = tostring(i)
				local button = S.button(world, strip, id, `Tab {i}`, function() select(id) end)
				button.Size = UDim2.fromOffset(0, Surfaces.TAB_BAR)
				button.AutomaticSize = Enum.AutomaticSize.X
				button.TextTruncate = Enum.TextTruncate.AtEnd
				button:AddTag "pl-tab"
				S.targetFloor(world, button)
				local mark = S.create(world, "Frame", "SelectionIndicator", button, {
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, Surfaces.TAB_INDICATOR),
				})
				mark.Position = UDim2.new(0, 0, 1, -Surfaces.TAB_INDICATOR)
				mark.Visible = false
				mark:AddTag "pl-tab-indicator"
				buttons[id], marks[id] = button, mark
			end
			local function shift(by: number) select(tostring(((tonumber(current) or 1) - 1 + by) % 5 + 1)) end
			local bumpers = {
				S.action(world, screen, "PreviousTab", 50, { Enum.KeyCode.ButtonL1 }, function() shift(-1) end),
				S.action(world, screen, "NextTab", 50, { Enum.KeyCode.ButtonR1 }, function() shift(1) end),
			}
			local function sync()
				local focusInBar = Surfaces.inside(S.selected(world), bar)
				for _, context in bumpers do
					context.Enabled = focusInBar
				end
			end
			local gui = world.guiService
			if gui then
				local connection = gui:GetPropertyChangedSignal("SelectedObject"):Connect(sync)
				release = function() connection:Disconnect() end
			end
			sync()
			select "1"
		end)
		local function tabButton(id: string): Node
			for _, node in world.target:GetDescendants() do
				if node:IsA "GuiButton" and node.Name == id then return world.node(node) end
			end
			error("missing tab " .. id, 0)
		end
		local function tabFacts(): string
			local rows: { string } = {}
			for i = 1, 5 do
				local button = tabButton(tostring(i))
				table.insert(rows, Surfaces.facts(world, "Tab" .. i, button))
				table.insert(
					rows,
					Surfaces.facts(world, "Underline" .. i, Surfaces.child(world, button, "SelectionIndicator"))
				)
			end
			return table.concat(rows, "\n")
		end
		return {
			step = function(index: number)
				local id = tostring(index % 5 + 1)
				expected = id
				local target = tabButton(id)
				local gui = world.guiService
				if gui then gui.SelectedObject = target end
				world.fire(target, "Activated")
				world.frame()
			end,
			snapshot = function()
				local id = assert(if lane == "facet" then assert(selection):peek() else current)
				assert(id == expected, "tab input did not select the requested page")
				return `{S.find(world, "Page" .. id).Text}:{Surfaces.labels(world, "Page ")}\n{tabFacts()}\n{S.observe(
					world,
					{
						"Tabs",
						"Content",
						"Page1",
						"Page2",
						"Page3",
						"Page4",
						"Page5",
					}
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
