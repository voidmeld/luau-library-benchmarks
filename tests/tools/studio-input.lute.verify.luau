--!strict
local Test = require "../harness"
local Headless = require "../../comparisons/ui-components/headless"
local Input = require "../../comparisons/ui-components/studio/input"
local Settle = require "../../comparisons/ui-components/studio/settle"
local Values = require "@verify/src/roblox/ui-values"
local describe, it, expect = Test.describe, Test.it, Test.expect

local function inputFixture(delivery: string?)
	local world = Headless.create()
	local button = world.new "TextButton"
	button.Name = "Target"
	world.pin(button, 100, 40)
	world.poke(button, "AbsolutePosition", world.types.Vector2.new(10, 20))
	local gui = world.new "GuiService"
	local events: { string } = {}
	local frames = 0
	local held = false
	local virtual: Input.Virtual = {
		SendMousePosition = function(_self: Input.Virtual, position: unknown)
			local at = Values.vector(position)
			local x, y = at.X, at.Y
			table.insert(events, `move:{x}:{y}`)
			world.poke(
				button,
				"GuiState",
				if x < 13
					then world.types.Enum.GuiState.Idle
					elseif held then world.types.Enum.GuiState.Press
					else world.types.Enum.GuiState.Hover
			)
		end,
		SendMouseButton = function(
			_self: Input.Virtual,
			position: unknown,
			kind: unknown,
			down: boolean,
			count: number
		)
			local at = Values.vector(position)
			local x, y = at.X, at.Y
			expect(kind == world.types.Enum.UserInputType.MouseButton1):toBe(true)
			expect(count):toBe(1)
			expect(down == held):toBe(false)
			table.insert(events, `mouse:{x}:{y}:{kind}:{down}:{count}`)
			held = down
			world.poke(
				button,
				"GuiState",
				if down then world.types.Enum.GuiState.Press else world.types.Enum.GuiState.Hover
			)
		end,
		SendKey = function(_self: Input.Virtual, down: boolean, code: unknown, repeatKey: boolean)
			table.insert(events, `key:{down}:{code}:{repeatKey}`)
			if down and delivery and delivery ~= "none" then
				local delivered = if delivery == "gamepad" and code == world.types.Enum.KeyCode.Four
					then world.types.Enum.KeyCode.DPadRight
					else code
				local facts = {
					KeyCode = delivered,
					UserInputType = if delivery == "gamepad"
						then world.types.Enum.UserInputType.Gamepad1
						else world.types.Enum.UserInputType.Keyboard,
				}
				world.fire(assert(world.inputService), "InputBegan", facts, false)
			end
		end,
	}
	local driver = Input {
		virtual = virtual,
		gui = gui,
		input = if delivery then world.inputService else nil,
		types = world.types,
		inset = function(): (number, number) return 3, 36 end,
		frame = function()
			frames += 1
		end,
	}
	return {
		world = world,
		button = button,
		gui = gui,
		driver = driver,
		events = events,
		frames = function(): number return frames end,
		stop = function()
			button:Destroy()
			gui:Destroy()
			world.dispose()
		end,
	}
end

describe("ui components", function()
	it("native activation uses measured geometry, the inset and a complete mouse pair", function()
		local fixture = inputFixture()
		fixture.driver.fire(fixture.button, "Activated")
		expect(table.concat(fixture.events, "|")):toBe "move:63:76|mouse:63:76:Enum.UserInputType.MouseButton1:true:1|mouse:63:76:Enum.UserInputType.MouseButton1:false:1"
		expect(fixture.frames()):toBe(3)
		fixture.stop()
	end)

	it("keyboard activation selects the actual control and releases the requested key", function()
		local fixture = inputFixture "keyboard"
		fixture.driver.fire(fixture.button, "Activated", {
			UserInputType = fixture.world.types.Enum.UserInputType.Keyboard,
			KeyCode = fixture.world.types.Enum.KeyCode.Return,
		})
		expect(fixture.gui.SelectedObject == fixture.button):toBe(true)
		expect(#fixture.events):toBe(2)
		expect(fixture.events[1]):toContain "key:true:Enum.KeyCode.Return:false"
		expect(fixture.events[2]):toContain "key:false:Enum.KeyCode.Return:false"
		expect(fixture.frames()):toBe(4)
		fixture.stop()
	end)

	it("keyboard keys leave delivery to the workload result because an input sink can consume them", function()
		local fixture = inputFixture "none"
		local before = fixture.world.census().connections
		local ok = pcall(fixture.driver.key, fixture.world.types.Enum.KeyCode.Return)
		expect(ok):toBe(true)
		expect(fixture.world.census().connections):toBe(before)
		fixture.stop()
	end)

	it("native feedback visits Hover, Press and Idle and checks delivered state", function()
		local fixture = inputFixture()
		for _, state in
			{
				fixture.world.types.Enum.GuiState.Hover,
				fixture.world.types.Enum.GuiState.Press,
				fixture.world.types.Enum.GuiState.Idle,
			}
		do
			fixture.driver.poke(fixture.button, "GuiState", state)
			expect(fixture.button.GuiState == state):toBe(true)
		end
		expect(fixture.events[#fixture.events]):toBe "move:1:1"
		fixture.stop()
	end)

	it("gamepad input requires delivered Gamepad1 events and releases its observer", function()
		for _, delivery in { "none", "keyboard", "gamepad" } do
			local fixture = inputFixture(delivery)
			local before = fixture.world.census().connections
			local ok = pcall(fixture.driver.key, fixture.world.types.Enum.KeyCode.DPadRight)
			expect(ok):toBe(delivery == "gamepad")
			expect(fixture.events[1]):toContain "Enum.KeyCode.Four"
			expect(fixture.events[2]):toBe "key:false:Enum.KeyCode.Four:false"
			expect(fixture.world.census().connections):toBe(before)
			fixture.stop()
		end
	end)

	it("native drag moves through intermediate positions before release", function()
		local fixture = inputFixture()
		local target = fixture.world.new "TextLabel"
		fixture.world.pin(target, 100, 40)
		fixture.world.poke(target, "AbsolutePosition", fixture.world.types.Vector2.new(10, 196))
		fixture.driver.drag(fixture.button, target)
		expect(#fixture.events):toBe(11)
		expect(fixture.events[1]):toBe "move:63:76"
		expect(fixture.events[2]):toBe "mouse:63:76:Enum.UserInputType.MouseButton1:true:1"
		expect(fixture.events[10]):toBe "move:63:252"
		expect(fixture.events[11]):toBe "mouse:63:252:Enum.UserInputType.MouseButton1:false:1"
		target:Destroy()
		fixture.stop()
	end)

	it("native input rejects an unmeasured target and unsupported event or property", function()
		local fixture = inputFixture()
		fixture.world.pin(fixture.button, 0, 0)
		local area = pcall(fixture.driver.fire, fixture.button, "Activated")
		local event = pcall(fixture.driver.fire, fixture.button, "DragEnd")
		local property = pcall(fixture.driver.poke, fixture.button, "AbsoluteSize", fixture.world.types.Vector2.zero)
		expect(area):toBe(false)
		expect(event):toBe(false)
		expect(property):toBe(false)
		expect(#fixture.events):toBe(0)
		fixture.stop()
	end)

	it("settling waits the requested real duration and always advances one frame", function()
		local now, frames = 0, 0
		local settle = Settle(function(): number return now end, function()
			now += 0.1
			frames += 1
		end)
		settle(0.25)
		expect(frames):toBe(3)
		settle()
		expect(frames):toBe(4)
	end)
end)
return nil
