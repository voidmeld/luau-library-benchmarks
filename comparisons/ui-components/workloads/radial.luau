--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Surfaces = require "./surfaces"
local shown = Surfaces.shown
local glyph = Surfaces.glyph
type Node = S.Node
type Sector = Surfaces.Sector
table.insert(workloads, {
	id = "radial-8-cycles",
	iterations = 32,
	what = "Open a four-command donut radial menu from its launcher, activate Wave and let it close, 8 times, with a checkpoint in the middle of each enter and exit. Both lanes size the inner radius from the launcher with a 96-pixel ring, fit each label box to its sector, catch outside input on a transparent scrim, draw four Path2D sectors and a centre close button, spread the ring out from 0.2 scale with the theme radial timings, highlight the candidate or focused sector, hide the launcher until the exit ends, and add the modal back and radial input contexts.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local motion = S.motion(world, lane)
		local actions = { "Wave", "Dance", "Point", "Cheer" }
		local items: { Types.RadialItem<string> } = {}
		local selected = ""
		local commits, expectedCommits = 0, 0
		for _, label in actions do
			local item: Types.RadialAction<string> = {
				id = label,
				label = label,
				onSelect = function()
					selected = label
					commits += 1
				end,
			}
			table.insert(items, item)
		end
		local parent: Node? = nil
		local launcher: Node? = nil
		local closeRing: (() -> ())? = nil
		local arrangeRing: (() -> ())? = nil
		local timeline: { opening: Node?, fading: Node?, opacity: Node? } = {}
		local Enum, D2, V2 = world.types.Enum, world.types.UDim2, world.types.Vector2
		assert(motion.present == "outCubic", "the radial spread applies the theme present easing")
		local function progress(node: Node): number
			local value = node.Value
			return if type(value) == "number" then value else 0
		end
		local openRing: () -> ()
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local spec: Types.RadialMenuSpec<string> = {
				label = "Emotes",
				items = items,
				preset = "donut",
				ringWidth = Surfaces.RADIAL.ring,
				contentFit = "none",
				AnchorPoint = V2.new(0.5, 0.5),
				Position = D2.fromScale(0.5, 0.5),
			}
			return UI.RadialMenu "Emotes"(spec)
		end, function(screen, sheet)
			parent = screen
			Surfaces.iconRules(world, sheet)
			Theme.utility(world, sheet, "pl-utility")
			Theme.rule(world, sheet, ".pl-glyph::UIPadding", Theme.padding(world, 0, 0))
			Theme.rule(world, sheet, ".pl-radial-sector", { Color3 = Theme.token "surfaceStrong" })
			Theme.rule(world, sheet, ".pl-radial-sector.pl-radial-candidate", { Color3 = Theme.token "selection" })
			local function track(name: string): Node
				local made = S.create(world, "NumberValue", name, screen)
				made.Value = 0
				made:GetPropertyChangedSignal("Value"):Connect(function()
					local apply = arrangeRing
					if apply then apply() end
				end)
				return made
			end
			timeline.opening, timeline.fading, timeline.opacity =
				track "RadialOpening", track "RadialFading", track "RadialOpacity"
			local button = S.button(world, screen, "Launcher", "Emotes", function()
				local close = closeRing
				if close then
					close()
				else
					openRing()
				end
			end)
			button.AnchorPoint = V2.new(0.5, 0.5)
			button.Position = D2.fromScale(0.5, 0.5)
			launcher = button
		end)
		local function arc(angle: number, inner: number, outer: number): { unknown }
			local radius = (inner + outer) / 2
			local trim = math.deg(math.asin(Surfaces.RADIAL.gap / 2 / radius))
			local from, to = math.rad(angle - 45 + trim), math.rad(angle + 45 - trim)
			local handle = 4 / 3 * math.tan((to - from) / 4) * radius
			local points: { unknown } = {}
			for _, at in { from, to } do
				local x, y = outer + math.sin(at) * radius, outer - math.cos(at) * radius
				local dx, dy = math.cos(at) * handle, math.sin(at) * handle
				table.insert(
					points,
					world.types.Path2DControlPoint.new(
						D2.fromOffset(x, y),
						D2.fromOffset(-dx, -dy),
						D2.fromOffset(dx, dy)
					)
				)
			end
			return points
		end
		openRing = function()
			local screen, button = assert(parent), assert(launcher)
			local extent = S.vector2(world, button.AbsoluteSize)
			local inner = math.max(Surfaces.RADIAL.floor, Surfaces.RADIAL.clearance, math.max(extent.X, extent.Y) / 2)
			local outer = inner + Surfaces.RADIAL.ring
			local viewport = S.vector2(world, screen.AbsoluteSize)
			local width = if viewport.X > 0 then viewport.X else 640
			local height = if viewport.Y > 0 then viewport.Y else 480
			local fx, fy = width / 2, height / 2
			if extent.X > 0 then
				local at = S.vector2(world, button.AbsolutePosition)
				fx, fy = at.X + extent.X / 2, at.Y + extent.Y / 2
			end
			local cx = math.clamp(fx, outer + 12, math.max(outer + 12, width - outer - 12))
			local cy = math.clamp(fy, outer + 20, math.max(outer + 20, height - outer - 20))
			local sectors = Surfaces.sectorsFor(actions, inner, outer)
			local still = S.reduced(world)
			local closing = false
			local candidate: number? = nil
			local buttons: { Node } = {}
			local wedges: { Node } = {}
			local shapes: { Node } = {}
			local contexts: { Node } = {}
			local restore = function() end
			local modal = S.blank(world, "Modal", nil, D2.fromScale(1, 1))
			modal.Active = true
			modal.ZIndex = 100
			modal.SelectionGroup = true
			local panel: Node
			local commit: Node? = nil
			local focused: number? = nil
			local function highlight(index: number?)
				candidate = index
				for at, item in buttons do
					if at == candidate or at == focused then
						item:AddTag(Theme.tags.selected)
						wedges[at]:AddTag "pl-radial-candidate"
					else
						item:RemoveTag(Theme.tags.selected)
						wedges[at]:RemoveTag "pl-radial-candidate"
					end
				end
				if commit then commit.Enabled = index ~= nil end
			end
			local opening, fading, opacity = assert(timeline.opening), assert(timeline.fading), assert(timeline.opacity)
			local function arrange()
				local shown, fade, appear = progress(opening), progress(fading), progress(opacity)
				local spread = Theme.motion.spread
				local scale = if still
					then 1
					else spread + (1 - spread) * Theme.outCubic(shown) * (1 - Theme.outCubic(fade))
				for index, sector in sectors do
					buttons[index].Position = D2.fromOffset(cx + sector.x * scale, cy + sector.y * scale)
					shapes[index].Position = D2.fromOffset(cx + sector.x * (scale - 1), cy + sector.y * (scale - 1))
				end
				panel.GroupTransparency = if still then 0 else 1 - (1 - math.max(1 - shown, fade)) * appear
			end
			local function close()
				if closing then return end
				closing = true
				closeRing = nil
				modal.Interactable = false
				contexts[#contexts].Enabled = false
				highlight(nil)
				restore()
				local function finish()
					if arrangeRing == arrange then arrangeRing = nil end
					modal:Destroy()
					button.Visible = true
				end
				if still then
					fading.Value = 1
					finish()
				else
					S.animate(world, fading, motion.radial.exit, "linear", { Value = 1 }, finish)
				end
			end
			closeRing = close
			local function choose(index: number)
				if closing then return end
				selected = actions[index]
				commits += 1
				close()
			end
			local catcher = S.blank(world, "Scrim", modal, D2.fromScale(1, 1))
			catcher.Active = true
			catcher.ZIndex = 100
			local outside = S.hit(world, "DismissTarget", modal, false, D2.fromScale(1, 1))
			outside.ZIndex = 100
			outside.Activated:Connect(function(...: unknown) close() end)
			panel = S.create(world, "CanvasGroup", "RadialPanel", modal, {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = D2.fromScale(1, 1),
			})
			panel.Active = true
			panel.ZIndex = 101
			panel.GroupTransparency = if still then 0 else 1
			S.trap(world, panel)
			local hit = S.hit(
				world,
				"CenterHit",
				panel,
				false,
				D2.fromOffset(
					math.max(Surfaces.RADIAL.hub, Surfaces.RADIAL.target),
					math.max(Surfaces.RADIAL.hub, Surfaces.RADIAL.target)
				)
			)
			hit.AnchorPoint = V2.new(0.5, 0.5)
			hit.Position = D2.fromOffset(cx, cy)
			hit.ZIndex = 104
			hit.Activated:Connect(function(...: unknown) close() end)
			local hub = math.min(Surfaces.RADIAL.hub, 2 * inner - 4)
			local center = S.button(world, panel, "Center", "", close)
			center.Size = D2.fromOffset(hub, hub)
			center.AutomaticSize = Enum.AutomaticSize.None
			center.AnchorPoint = V2.new(0.5, 0.5)
			center.Position = D2.fromOffset(cx, cy)
			center.ZIndex = 105
			center:AddTag "pl-utility"
			center:AddTag "pl-glyph"
			S.create(world, "UICorner", "UICorner", center).CornerRadius = world.types.UDim.new(1, 0)
			local cross =
				glyph(world, center, { { { 0.26, 0.26 }, { 0.74, 0.74 } }, { { 0.74, 0.26 }, { 0.26, 0.74 } } })
			cross.AnchorPoint = V2.new(0.5, 0.5)
			cross.Position = D2.fromScale(0.5, 0.5)
			for index, sector in sectors do
				local holder = S.blank(world, "Sector-" .. sector.label, panel, D2.fromScale(1, 1))
				local shape = S.blank(world, "Paint", holder, D2.fromOffset(2 * outer, 2 * outer))
				shape.AnchorPoint = V2.new(0.5, 0.5)
				local wedge = S.create(world, "Path2D", "Sector", shape)
				wedge.Thickness = outer - inner
				wedge.Closed = false
				wedge.ZIndex = 102
				wedge:AddTag "pl-radial-sector"
				local path = Surfaces.path(wedge)
				path:SetControlPoints(arc(sector.angle, inner, outer))
				local item = S.button(world, holder, sector.label, sector.label, function() choose(index) end)
				local floor = item:FindFirstChild "TargetFloor"
				if floor then floor:Destroy() end
				item:AddTag "pl-utility"
				item:AddTag "pl-glyph"
				item.AutomaticSize = Enum.AutomaticSize.None
				item.Size = D2.fromOffset(sector.width, sector.height)
				item.AnchorPoint = V2.new(0.5, 0.5)
				item.ClipsDescendants = true
				item.TextWrapped = false
				item.ZIndex = 105
				item.MouseEnter:Connect(function(...: unknown)
					local input = world.inputService
					if input == nil or input.PreferredInput ~= Enum.PreferredInput.Touch then highlight(index) end
				end)
				item.MouseLeave:Connect(function(...: unknown) highlight(nil) end)
				item.SelectionGained:Connect(function(...: unknown)
					focused = index
					highlight(index)
				end)
				buttons[index], wedges[index], shapes[index] = item, wedge, shape
			end
			local function toward(dx: number, dy: number): () -> ()
				return function()
					local index, inward = Surfaces.ringStep(sectors, candidate, dx, dy)
					local gui = world.guiService
					if inward then
						highlight(nil)
						if gui then gui.SelectedObject = center end
					elseif index then
						highlight(index)
						if gui then gui.SelectedObject = buttons[index] end
					end
				end
			end
			table.insert(
				contexts,
				S.action(world, modal, "ModalBack", 2000, { Enum.KeyCode.Escape, Enum.KeyCode.ButtonB }, close)
			)
			table.insert(
				contexts,
				S.inputs(world, modal, "Radial", 2200, {
					{
						name = "RadialAim",
						keys = { Enum.KeyCode.Thumbstick1 },
						aim = function(value: unknown)
							if world.types.typeof(value) ~= "Vector2" then return end
							local aim = S.vector2(world, value)
							if aim.Magnitude < 0.5 then return end
							highlight(math.floor((math.deg(math.atan2(aim.X, aim.Y)) + 45) % 360 / 90) + 1)
						end,
					},
					{
						name = "RadialCommit",
						keys = { Enum.KeyCode.ButtonA, Enum.KeyCode.Return },
						pressed = function()
							if candidate then choose(candidate) end
						end,
					},
					{ name = "Radial-up", keys = { Enum.KeyCode.DPadUp, Enum.KeyCode.Up }, pressed = toward(0, -1) },
					{
						name = "Radial-right",
						keys = { Enum.KeyCode.DPadRight, Enum.KeyCode.Right },
						pressed = toward(1, 0),
					},
					{
						name = "Radial-down",
						keys = { Enum.KeyCode.DPadDown, Enum.KeyCode.Down },
						pressed = toward(0, 1),
					},
					{
						name = "Radial-left",
						keys = { Enum.KeyCode.DPadLeft, Enum.KeyCode.Left },
						pressed = toward(-1, 0),
					},
				})
			)
			commit = Surfaces.child(world, contexts[#contexts], "RadialCommit")
			highlight(nil)
			button.Visible = false
			modal.Parent = screen
			if Surfaces.selecting(world) then restore = S.focus(world, buttons[1]) end
			arrangeRing = arrange
			opening.Value = 0
			if still then
				fading.Value, opacity.Value, opening.Value = 0, 1, 1
			else
				S.animate(world, opening, motion.radial.enter, "linear", { Value = 1 })
				S.animate(world, fading, motion.radial.exit, "linear", { Value = 0 })
				S.animate(world, opacity, motion.radial.exit, "linear", { Value = 1 })
			end
			arrange()
		end
		local function sectorInk(label: string): string
			local holder = Surfaces.child(world, world.target, "Sector-" .. label, true)
			local path = Surfaces.child(world, holder, "Sector", true)
			return if path then S.rgb(world, path:GetStyled "Color3") else "absent"
		end
		local function scrim(): string
			local node = Surfaces.child(world, world.target, "Scrim", true)
			if node == nil then return "absent" end
			return `{S.number(node:GetStyled "BackgroundTransparency", 3)} active={tostring(node.Active)}`
		end
		local function preview(): string
			local node = Surfaces.child(world, world.target, "SelectionPreview", true)
			return if node and shown(world, node) then tostring(node.Text) else ""
		end
		return {
			step = function(index: number)
				local phase = (index - 1) % 4
				if phase == 0 then
					world.fire(S.find(world, "Launcher"), "Activated")
					world.frame(motion.radial.enter / 2)
				elseif phase == 2 then
					local target: Node? = nil
					for _, node in world.target:GetDescendants() do
						if node:IsA "TextButton" and node.Text == "Wave" then
							target = world.node(node)
							break
						end
					end
					expectedCommits += 1
					world.fire(assert(target, "Wave target missing"), "Activated")
					world.frame(motion.radial.exit / 2)
				else
					S.settle(world, math.max(motion.radial.enter, motion.radial.exit))
				end
				assert(commits == expectedCommits, "radial input did not commit exactly once")
			end,
			snapshot = function()
				local names = { "CenterHit", "Center", "Wave", "Dance", "Point", "Cheer" }
				local launcherNode = S.find(world, "Launcher")
				local launcherShown = shown(world, launcherNode)
				if launcherShown then table.insert(names, 1, "Launcher") end
				local inks: { string } = {}
				for _, label in actions do
					table.insert(inks, `{label}={sectorInk(label)}`)
				end
				return `{selected}\nlauncher={launcherShown} scrim={scrim()} preview={preview()}\nsectors {table.concat(
					inks,
					" "
				)}\n{S.observe(world, names)}`
			end,
			stop = stop,
		}
	end,
})

return workloads
