--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local Roblox = require "@verify/src/roblox"
local workloads: { Types.Workload } = {}
local Inputs = require "./inputs"
local segmented = Inputs.segmented
local release = Inputs.release
type Segmented = Inputs.Segmented
type Option = Inputs.Option
type Owned = Inputs.Owned
table.insert(workloads, {
	id = "text-input-200",
	iterations = 200,
	what = "Type 200 characters through a native TextBox; validation rejects punctuation and accepts letters. While the field edits, an InputContext holds the arrow keys and Escape or ButtonB cancels to the text at focus; the 100th character is followed by a cancel and the next by a new focus.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local value = S.model(world, lane, "")
		local function validate(proposed: string): string?
			return if string.find(proposed, "[^a-z]") then nil else proposed
		end
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			return UI.TextInput "Name" { value = assert(value), validate = validate, placeholder = "Player name" }
		end, function(screen, sheet)
			local Enum = world.types.Enum
			Theme.fields(world, sheet)
			local input = S.create(world, "TextBox", "Name", nil, {
				Text = "",
				PlaceholderText = "Player name",
				ClearTextOnFocus = false,
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = world.types.UDim2.new(1, 0, 0, 44),
			})
			local field = Inputs.field(input)
			input.TextYAlignment = Enum.TextYAlignment.Center
			S.tag(input, Theme.tags.text, Theme.tags.body, Theme.tags.field)
			S.padding(world, input, Theme.fieldInset.x, Theme.fieldInset.y)
			local accepted, snapshot, editing, writing = "", "", false, false
			local function write(text: string)
				writing = true
				input.Text = text
				writing = false
			end
			local holding: S.Node, cancelling: S.Node
			local function edit(on: boolean)
				editing = on
				holding.Enabled, cancelling.Enabled = on, on
			end
			local function cancel()
				if not editing then return end
				edit(false)
				accepted = snapshot
				write(accepted)
				if field:IsFocused() then input:ReleaseFocus() end
			end
			holding, cancelling = S.editing(world, screen, cancel)
			edit(false)
			field.Focused:Connect(function()
				if not editing then
					snapshot = accepted
					edit(true)
				end
			end)
			field.FocusLost:Connect(function(_entered: boolean, cause: unknown)
				local key = if type(cause) == "table" or type(cause) == "userdata"
					then Inputs.facts(cause).KeyCode
					else nil
				if key == Enum.KeyCode.Escape or key == Enum.KeyCode.ButtonB then
					cancel()
				elseif editing then
					edit(false)
					write(accepted)
				end
			end)
			input:GetPropertyChangedSignal("Text"):Connect(function()
				local proposed = input.Text
				if writing or not editing or type(proposed) ~= "string" then return end
				accepted = validate(proposed) or accepted
				if proposed ~= accepted then write(accepted) end
			end)
			input.Parent = screen
		end)
		S.fire(world, "Name", "Focused")
		local editor = S.find(world, "Name")
		local field = Inputs.field(editor)
		local cancelAt = 100
		return {
			step = function(index: number)
				if index == cancelAt + 1 then S.fire(world, "Name", "Focused") end
				local text = editor.Text
				assert(type(text) == "string")
				editor.Text = text .. (if index % 10 == 0 then "!" else "a")
				if index == cancelAt then
					local escape = world.types.Enum.KeyCode.Escape
					if world.key and field:IsFocused() then
						world.key(escape)
					else
						world.fire(editor, "FocusLost", false, { KeyCode = escape })
					end
				end
			end,
			snapshot = function() return S.observe(world, { "Name" }) end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "button-feedback-50",
	iterations = 15,
	what = "Visit 15 of 50 buttons through Hover, Press and Idle, one frame each. Facet uses its theme state rules; plain uses its own Hover and Press StyleRules with the same colours and timings. Checkpoints compare the styled paint during the release transition and after it settles; the Studio driver uses real mouse input.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local count, visits, settle = 50, 15, 5
		local stop = S.mount(world, lane, function()
			local UI = world.UI
			local children: { Types.Node } = {}
			for i = 1, count do
				table.insert(children, UI.Button("Action" .. i) { label = `Action {i}`, onActivate = function() end })
			end
			return UI.Grid "Actions" { columns = 5, gap = 8, table.unpack(children) }
		end, function(screen)
			local root = S.grid(world, screen, "Actions", 5)
			for i = 1, count do
				S.button(world, root, "Action" .. i, `Action {i}`, function() end)
			end
		end)
		local buttons = {}
		for i = 1, count do
			table.insert(buttons, S.find(world, "Action" .. i))
		end
		local visited, trail = 0, ""
		return {
			step = function(index: number)
				local button = buttons[index]
				local seen = { Inputs.channels(button, "BackgroundColor3") }
				for _, state in
					{ world.types.Enum.GuiState.Hover, world.types.Enum.GuiState.Press, world.types.Enum.GuiState.Idle }
				do
					world.poke(button, "GuiState", state)
					assert(button.GuiState == state, "button feedback did not reach the requested state")
					world.frame()
					table.insert(seen, Inputs.channels(button, "BackgroundColor3"))
				end
				visited, trail = index, table.concat(seen, ">")
			end,
			snapshot = function()
				local names = { "Actions" }
				if visited > settle then table.insert(names, "Action" .. visited - settle) end
				local moving = visited > 0 and visited < visits
				if moving then table.insert(names, "Action" .. visited) end
				return S.observe(world, names) .. (if moving and S.simulated(world) then `\ntrail={trail}` else "")
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "stepper-segments-100",
	iterations = 100,
	what = "Change a bounded quantity and a segmented choice 100 times, then render one frame. Every tenth change goes through the Increase button and a segment's Activated input, the rest through the application model. The stepper has 44-pixel Decrease and Increase icon buttons that repeat while held and disable at the limits; the picker selection fill slides with the theme control spring.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local quantity, selected = S.model(world, lane, 0), S.model(world, lane, "a")
		local options: { Option } = { { value = "a", label = "Solo" }, { value = "b", label = "Team" } }
		local bounds = { min = 0, max = 100 }
		local owned: Owned = { cleanups = {} }
		local count, choice = 0, "a"
		local setQuantity: (number) -> () = function() end
		local picker: Segmented? = nil
		local summary: S.Node? = nil
		local mounted = S.mount(world, lane, function()
			local UI = world.UI
			return UI.VStack "Choices" {
				width = 640,
				gap = 8,
				UI.Stepper "Quantity" { value = assert(quantity), min = 0, max = 100 },
				UI.Picker "Mode" { selected = assert(selected), options = options, style = "segmented" },
				UI.Text "Summary" {
					text = function(use: Types.Use) return `{use(assert(quantity))}:{use(assert(selected))}` end,
				},
			}
		end, function(screen, sheet)
			local Enum, UDim, UDim2, Vector2 =
				world.types.Enum, world.types.UDim, world.types.UDim2, world.types.Vector2
			Inputs.segmentRules(world, sheet)
			Theme.rule(world, sheet, "." .. Inputs.STEPPER_TRACK, Theme.plate "control")
			Theme.rule(world, sheet, `.{Inputs.STEPPER_TRACK}::UICorner`, Theme.corner(world, Theme.radius.control))
			Theme.utility(world, sheet, Inputs.STEPPER_BUTTON)
			Theme.rule(world, sheet, `.{Inputs.STEPPER_BUTTON}.{Theme.tags.disabled}`, { BackgroundTransparency = 0.6 })
			Theme.rule(world, sheet, `.{Inputs.GLYPH} > Path2D`, { Color3 = Theme.token "content" })
			local root = S.stack(world, nil, "Choices", false, { width = 640, gap = 8 })
			local stepper = S.create(world, "Frame", "Quantity", nil, {
				BackgroundTransparency = 1,
				Selectable = true,
				Size = UDim2.fromOffset(0, 0),
				AutomaticSize = Enum.AutomaticSize.XY,
			})
			local content = S.create(world, "Frame", "Content", stepper, {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(0, 44),
				AutomaticSize = Enum.AutomaticSize.X,
			})
			local row = S.create(world, "UIListLayout", "UIListLayout", content, {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 12),
			})
			row.VerticalAlignment = Enum.VerticalAlignment.Center
			local controls = S.create(world, "Frame", "Controls", content, {
				Size = UDim2.fromOffset(0, 44),
				AutomaticSize = Enum.AutomaticSize.X,
			})
			controls.LayoutOrder = 2
			controls:AddTag(Inputs.STEPPER_TRACK)
			local strip = S.create(world, "UIListLayout", "UIListLayout", controls, {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
			})
			strip.VerticalAlignment = Enum.VerticalAlignment.Center
			local padding = S.create(world, "UIPadding", "UIPadding", controls)
			padding.PaddingLeft, padding.PaddingRight = UDim.new(0, 2), UDim.new(0, 2)
			local readout = S.create(world, "TextLabel", "Value", controls, {
				Text = "0",
				Size = UDim2.fromOffset(40, 44),
			})
			readout.LayoutOrder = 2
			readout.TextYAlignment = Enum.TextYAlignment.Center
			S.tag(readout, Theme.tags.text, Theme.tags.body)
			local buttons: { [number]: S.Node } = {}
			local function allowed(direction: number): boolean
				return if direction < 0 then count > bounds.min else count < bounds.max
			end
			local painted: { [number]: boolean } = {}
			local function paint()
				for direction, button in buttons do
					local open = allowed(direction)
					if painted[direction] ~= open then
						painted[direction] = open
						button.Interactable = open
						if open then
							button:RemoveTag(Theme.tags.disabled)
						else
							button:AddTag(Theme.tags.disabled)
						end
					end
				end
			end
			setQuantity = function(value: number)
				local nextValue = math.clamp(value, bounds.min, bounds.max)
				if nextValue == count then return end
				count = nextValue
				S.setText(world, readout, tostring(count))
				S.setText(world, assert(summary), `{count}:{choice}`)
				paint()
			end
			for _, entry in
				{
					{ name = "Decrease", direction = -1, strokes = { { 0.22, 0.5, 0.78, 0.5 } } },
					{
						name = "Increase",
						direction = 1,
						strokes = { { 0.5, 0.22, 0.5, 0.78 }, { 0.22, 0.5, 0.78, 0.5 } },
					},
				}
			do
				local direction = entry.direction
				local repeated = false
				local button = S.button(world, controls, entry.name, "", function()
					if not repeated and allowed(direction) then setQuantity(count + direction) end
					repeated = false
				end)
				button.Size = UDim2.fromOffset(44, 44)
				button.AutomaticSize = Enum.AutomaticSize.None
				button.Selectable = false
				button.LayoutOrder = if direction < 0 then 1 else 3
				button:AddTag(Inputs.STEPPER_BUTTON)
				local icon = S.create(world, "ImageLabel", "LeadingIcon", button, {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(20, 20),
				})
				icon.AnchorPoint = Vector2.new(0.5, 0.5)
				icon.Position = UDim2.fromScale(0.5, 0.5)
				icon:AddTag(Inputs.GLYPH)
				for _, line in entry.strokes do
					local stroke = S.create(world, "Path2D", "Stroke", icon)
					stroke.Thickness = 20 / 12
					local path = Inputs.path(stroke)
					path:SetControlPoints {
						world.types.Path2DControlPoint.new(UDim2.fromScale(line[1], line[2]), UDim2.new(), UDim2.new()),
						world.types.Path2DControlPoint.new(UDim2.fromScale(line[3], line[4]), UDim2.new(), UDim2.new()),
					}
				end
				local held = false
				local beat: Roblox.Connection? = nil
				local function stop()
					held = false
					if beat then
						beat:Disconnect()
						beat = nil
					end
				end
				local events = Inputs.events(button)
				button.InputBegan:Connect(function(input: unknown)
					local facts = Inputs.facts(input)
					local presses: { unknown } = {
						Enum.UserInputType.MouseButton1,
						Enum.UserInputType.Touch,
						Enum.KeyCode.ButtonA,
						Enum.KeyCode.Return,
						Enum.KeyCode.Space,
					}
					if
						not allowed(direction)
						or not (table.find(presses, facts.UserInputType) or table.find(presses, facts.KeyCode))
					then
						return
					end
					stop()
					held, repeated = true, false
					beat = Inputs.repeater(
						world,
						function(): boolean return held and allowed(direction) and button.Interactable ~= false end,
						function()
							repeated = true
							setQuantity(count + direction)
						end,
						stop
					)
				end)
				events.InputEnded:Connect(stop)
				button.MouseLeave:Connect(stop)
				table.insert(owned.cleanups, stop)
				buttons[direction] = button
			end
			paint()
			Inputs.adjustment(
				world,
				screen,
				owned,
				stepper,
				function(): number return count end,
				bounds,
				function(direction: number) setQuantity(count + direction) end
			)
			stepper.Parent = root
			stepper.LayoutOrder = 1
			local made = segmented(world, owned, "Mode", options, "a", function(value: string)
				choice = value
				S.setText(world, assert(summary), `{count}:{choice}`)
			end)
			picker = made
			made.node.LayoutOrder = 2
			made.node.Parent = root
			summary = S.fill(world, S.text(world, root, "Summary", "0:a", true))
			assert(summary).LayoutOrder = 3
			root.Parent = screen
		end)
		local function stop()
			release(owned)
			mounted()
		end
		local function styled(name: string, property: string): string
			local value = S.find(world, name):GetStyled(property)
			return if type(value) == "number" then string.format("%.3f", value) else tostring(value)
		end
		return {
			step = function(index: number)
				local nextChoice = if index % 2 == 0 then "a" else "b"
				if index % 10 == 1 then
					S.fire(world, "Increase", "Activated")
					world.fire(assert(S.find(world, "Mode"):FindFirstChild(nextChoice)), "Activated")
				elseif lane == "facet" then
					assert(quantity):set(index)
					assert(selected):set(nextChoice)
				else
					setQuantity(index)
					if choice ~= nextChoice then
						choice = nextChoice
						assert(picker).choose(nextChoice)
						S.setText(world, assert(summary), `{count}:{choice}`)
					end
				end
				world.frame()
			end,
			snapshot = function()
				local controls = {}
				for _, name in { "Decrease", "Increase" } do
					local button = S.find(world, name)
					table.insert(
						controls,
						`{name}: interactable={button.Interactable} textAlpha={styled(name, "TextTransparency")} selectable={button.Selectable}`
					)
				end
				local names = {
					"Choices",
					"Quantity",
					"Controls",
					"Decrease",
					"Value",
					"Increase",
					"Mode",
					"a",
					"b",
					"SelectionFill",
				}
				table.insert(names, "Summary")
				return S.observe(world, names) .. "\n" .. table.concat(controls, "\n")
			end,
			stop = stop,
		}
	end,
})

return workloads
