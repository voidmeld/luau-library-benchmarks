--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local workloads: { Types.Workload } = {}
local Inputs = require "./inputs"
local segmented = Inputs.segmented
type Adjusted = Inputs.Adjusted
type Option = Inputs.Option
type Owned = Inputs.Owned
table.insert(workloads, {
	id = "settings-17-values",
	iterations = 17,
	what = "Change ten toggles, four sliders and three segmented pickers; native value readouts show the result. Toggles and picker segments change through their Activated input, sliders through the model in headless worlds and a track drag in Studio. While a slider holds native selection, its arrow, shoulder and cancel InputContexts follow its value; the picker selection fill slides with the theme control spring.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local toggles: { Types.Value<boolean> } = {}
		local sliders: { Types.Value<number> } = {}
		local pickers: { Types.Value<string> } = {}
		if lane == "facet" then
			for _ = 1, 10 do
				table.insert(toggles, world.Compose.cell(false))
			end
			for _ = 1, 4 do
				table.insert(sliders, world.Compose.cell(0))
			end
			for _ = 1, 3 do
				table.insert(pickers, world.Compose.cell "low")
			end
		end
		local options: { Option } = { { value = "low", label = "Low" }, { value = "high", label = "High" } }
		local range = { min = 0, max = 1, step = 0.1 }
		local owned: Owned = { cleanups = {} }
		local valueNodes: { S.Node } = {}
		local plainToggles: { boolean } = table.create(10, false)
		local plainSliders: { number } = table.create(4, 0)
		local setSlider: (number, number) -> () = function() end
		local mounted = S.mount(world, lane, function()
			local UI = world.UI
			local children: { Types.Node } = {}
			for i, value in toggles do
				table.insert(
					children,
					UI.Toggle("Toggle" .. i) { label = `Option {i}`, value = value, presentation = "button" }
				)
			end
			for i, value in sliders do
				table.insert(children, UI.Slider("Slider" .. i) { value = value, min = 0, max = 1, step = 0.1 })
			end
			for i, selected in pickers do
				table.insert(
					children,
					UI.Picker("Picker" .. i) { selected = assert(selected), options = options, style = "segmented" }
				)
			end
			for i = 1, 17 do
				table.insert(
					children,
					UI.Text("Value" .. i) {
						text = function(use: Types.Use)
							if i <= 10 then return if use(toggles[i]) then "1" else "0" end
							if i <= 14 then return tostring(use(sliders[i - 10])) end
							return if use(pickers[i - 14]) == "high" then "1" else "0"
						end,
					}
				)
			end
			return UI.VStack "Settings" { width = 640, gap = 8, table.unpack(children) }
		end, function(screen, sheet)
			local Enum, UDim, UDim2, Vector2 =
				world.types.Enum, world.types.UDim, world.types.UDim2, world.types.Vector2
			Inputs.segmentRules(world, sheet)
			for _, role in
				{ { Inputs.RAIL, "control" }, { Inputs.SLIDER_FILL, "selection" }, { Inputs.THUMB, "accent" } }
			do
				Theme.rule(world, sheet, "." .. role[1], Theme.plate(role[2]))
			end
			local root = S.stack(world, nil, "Settings", false, { width = 640, gap = 8 })
			for i = 1, 10 do
				local toggle: S.Node
				toggle = S.button(world, root, "Toggle" .. i, `Option {i}`, function()
					plainToggles[i] = not plainToggles[i]
					if plainToggles[i] then
						toggle:AddTag(Theme.tags.selected)
					else
						toggle:RemoveTag(Theme.tags.selected)
					end
					S.setText(world, valueNodes[i], if plainToggles[i] then "1" else "0")
				end)
			end
			local parts: { { fill: S.Node, thumb: S.Node, readout: S.Node, adjusted: Adjusted? } } = {}
			setSlider = function(index: number, value: number)
				local nextValue = Inputs.quantize(value, range)
				if plainSliders[index] == nextValue then return end
				plainSliders[index] = nextValue
				local part = parts[index]
				local fraction = (nextValue - range.min) / (range.max - range.min)
				local shift = math.round((0.5 - fraction) * Inputs.KNOB)
				part.fill.Size = UDim2.new(fraction, shift, 0, 6)
				part.thumb.Position = UDim2.new(fraction, shift, 0.5, 0)
				S.setText(world, part.readout, Inputs.formatted(nextValue))
				S.setText(world, valueNodes[10 + index], tostring(nextValue))
				if part.adjusted then part.adjusted.refresh() end
			end
			local input = if world.inputService then Inputs.service(world.inputService) else nil
			local drags: { S.Node } = {}
			local lastInput: unknown = if input then input:GetLastInputType() else nil
			local function pointer(): boolean
				local preferred: unknown = if input then input.PreferredInput else nil
				return preferred ~= Enum.PreferredInput.Gamepad and lastInput ~= Enum.UserInputType.Keyboard
			end
			for i = 1, 4 do
				local slider = S.create(world, "Frame", "Slider" .. i, nil, {
					BackgroundTransparency = 1,
					Selectable = true,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				local row = S.create(world, "UIListLayout", "UIListLayout", slider, {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8),
				})
				row.VerticalAlignment = Enum.VerticalAlignment.Center
				local track = S.create(world, "Frame", "Track", slider, {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(0, 44),
				})
				track.LayoutOrder = 1
				local function bar(name: string, role: string): S.Node
					local node = S.create(world, "Frame", name, track, { Size = UDim2.new(1, 0, 0, 6) })
					node.AnchorPoint = Vector2.new(0, 0.5)
					node.Position = UDim2.fromScale(0, 0.5)
					node:AddTag(role)
					S.create(world, "UICorner", "UICorner", node).CornerRadius = UDim.new(0, 3)
					return node
				end
				bar("Rail", Inputs.RAIL)
				local fill = bar("Fill", Inputs.SLIDER_FILL)
				fill.Size = UDim2.new(0, Inputs.KNOB / 2, 0, 6)
				local stop = S.create(world, "Frame", "ThumbStop", track, {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(44, 44),
				})
				stop.AnchorPoint = Vector2.new(0.5, 0.5)
				stop.Position = UDim2.new(0, Inputs.KNOB / 2, 0.5, 0)
				stop.ZIndex = 3
				local thumb =
					S.create(world, "Frame", "Thumb", stop, { Size = UDim2.fromOffset(Inputs.KNOB, Inputs.KNOB) })
				thumb.AnchorPoint = Vector2.new(0.5, 0.5)
				thumb.Position = UDim2.fromScale(0.5, 0.5)
				thumb:AddTag(Inputs.THUMB)
				S.create(world, "UICorner", "UICorner", thumb).CornerRadius = UDim.new(1, 0)
				S.create(world, "UICorner", "UICorner", stop).CornerRadius = UDim.new(0.5, 0)
				local detector = S.create(world, "UIDragDetector", "Drag", track)
				detector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
				detector.Enabled = pointer()
				table.insert(drags, detector)
				S.create(world, "UISizeConstraint", "UISizeConstraint", track, { MinSize = Vector2.new(44, 44) })
				S.create(world, "UIFlexItem", "UIFlexItem", track).FlexMode = Enum.UIFlexMode.Fill
				local readout = S.create(world, "TextLabel", "Value", slider, {
					Text = "0",
					Size = UDim2.fromOffset(44, 0),
					AutomaticSize = Enum.AutomaticSize.XY,
					TextXAlignment = Enum.TextXAlignment.Right,
				})
				readout.LayoutOrder = 2
				S.tag(readout, Theme.tags.text, Theme.tags.body)
				parts[i] = { fill = fill, thumb = stop, readout = readout }
				local snapshot: number? = nil
				local function drive(position: unknown)
					if snapshot == nil then return end
					local point = S.vector2(world, position).X - S.vector2(world, track.AbsolutePosition).X
					local length = S.vector2(world, track.AbsoluteSize).X
					if length <= 0 then return end
					local travel = length - Inputs.KNOB
					local fraction = if travel > 0 then (point - Inputs.KNOB / 2) / travel else 0.5
					setSlider(i, range.min + math.clamp(fraction, 0, 1) * (range.max - range.min))
				end
				local function cancel()
					local restore = snapshot
					snapshot = nil
					if restore ~= nil then setSlider(i, restore) end
				end
				local signals = Inputs.dragged(detector)
				signals.DragStart:Connect(function(position: unknown)
					snapshot = plainSliders[i]
					drive(position)
				end)
				signals.DragContinue:Connect(drive)
				signals.DragEnd:Connect(function() snapshot = nil end)
				parts[i].adjusted = Inputs.adjustment(
					world,
					screen,
					owned,
					slider,
					function(): number return plainSliders[i] end,
					range,
					function(direction: number) setSlider(i, Inputs.stepped(plainSliders[i], direction, range)) end,
					cancel
				)
				slider.Parent = root
				slider.LayoutOrder = 10 + i
			end
			if input then
				local function sync()
					local allowed = pointer()
					for _, detector in drags do
						detector.Enabled = allowed
					end
				end
				local preferred = input:GetPropertyChangedSignal("PreferredInput"):Connect(sync)
				local changed = input.LastInputTypeChanged:Connect(function(kind: unknown)
					lastInput = kind
					sync()
				end)
				table.insert(owned.cleanups, function()
					preferred:Disconnect()
					changed:Disconnect()
				end)
			end
			for i = 1, 3 do
				local picker = segmented(
					world,
					owned,
					"Picker" .. i,
					options,
					"low",
					function(value: string) S.setText(world, valueNodes[14 + i], if value == "high" then "1" else "0") end
				)
				picker.node.LayoutOrder = 14 + i
				picker.node.Parent = root
			end
			for i = 1, 17 do
				valueNodes[i] = S.fill(world, S.text(world, root, "Value" .. i, "0", true))
				valueNodes[i].LayoutOrder = 17 + i
			end
			root.Parent = screen
		end)
		local function stop()
			Inputs.release(owned)
			mounted()
		end
		local function part(name: string, index: number, child: string): S.Node
			local container = S.find(world, name .. index)
			return world.node(assert(container:FindFirstChild(child, true), "missing " .. child))
		end
		local function round(value: number): string return string.format("%.0f", value) end
		local function geometry(node: S.Node): string
			local at, size = S.vector2(world, node.AbsolutePosition), S.vector2(world, node.AbsoluteSize)
			return `{round(at.X)},{round(at.Y)} {round(size.X)}x{round(size.Y)}`
		end
		local names =
			{ "Settings", "Track", "Rail", "Fill", "ThumbStop", "Thumb", "Value", "low", "high", "SelectionFill" }
		for i = 1, 10 do
			table.insert(names, "Toggle" .. i)
		end
		for i = 1, 4 do
			table.insert(names, "Slider" .. i)
		end
		for i = 1, 3 do
			table.insert(names, "Picker" .. i)
		end
		for i = 1, 17 do
			table.insert(names, "Value" .. i)
		end
		return {
			step = function(index: number)
				if index <= 10 then
					S.fire(world, "Toggle" .. index, "Activated")
				elseif index <= 14 then
					local slider = index - 10
					local drag = world.drag
					if drag then
						local node = S.find(world, "Slider" .. slider)
						local extent = S.vector2(world, node.AbsoluteSize)
						drag(node, node, { X = extent.X - 1, Y = extent.Y / 2 })
					elseif lane == "facet" then
						sliders[slider]:set(1)
					else
						setSlider(slider, 1)
					end
				else
					local picker = index - 14
					world.fire(part("Picker", picker, "high"), "Activated")
				end
				world.frame()
			end,
			snapshot = function()
				local rows = { S.observe(world, names) }
				do
					for i = 1, 4 do
						local fill, thumb = part("Slider", i, "Fill"), part("Slider", i, "ThumbStop")
						table.insert(
							rows,
							`Slider{i}: fill={geometry(fill)} thumb={geometry(thumb)} paint={Inputs.channels(
								fill,
								"BackgroundColor3"
							)}`
						)
					end
					for i = 1, 3 do
						local fill = part("Picker", i, "SelectionFill")
						local facts = { `Picker{i}: fill={geometry(fill)} shown={fill.Visible}` }
						for _, key in { "low", "high" } do
							local segment = part("Picker", i, key)
							table.insert(
								facts,
								`{key}={Inputs.channels(segment, "TextColor3")}/{string.format(
									"%.3f",
									tonumber(segment:GetStyled "BackgroundTransparency") or -1
								)}`
							)
						end
						table.insert(rows, table.concat(facts, " "))
					end
				end
				return table.concat(rows, "\n")
			end,
			stop = stop,
		}
	end,
})

return workloads
