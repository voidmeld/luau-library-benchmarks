--!strict
local Test = require "../harness"
local Headless = require "../../comparisons/ui-components/headless"
local Types = require "../../comparisons/ui-components/types"
local Workloads = require "../../comparisons/ui-components/workloads"
local Checkpoints = require "../../comparisons/ui-components/checkpoints"
local Unsupported = require "../../comparisons/ui-components/studio/unsupported"
local S = require "../../comparisons/ui-components/workloads/support"
local Theme = require "../../comparisons/ui-components/workloads/plain-theme"
local Report = require "../../comparisons/ui-components/report"
local Roblox = require "@verify/src/roblox"
local describe, it, expect = Test.describe, Test.it, Test.expect

local function workload(id: string): Types.Workload
	for _, candidate in Workloads.all do
		if candidate.id == id then return candidate end
	end
	error("missing workload " .. id, 0)
end

describe("ui components", function()
	it("reports disclose loader fallbacks without splitting the measurement table", function()
		local row: Report.Row = {
			workload = "fixture",
			iterations = 1,
			lane = "plain",
			microseconds = 1,
			lowest = 1,
			highest = 1,
			mountedKb = 1,
			teardownKb = 0,
			writes = 1,
			created = 1,
		}
		local markdown = Report.markdown({ row }, "harness", "facet", {}, { "fixture.luau" })
		expect(markdown):toContain "Loader fallbacks: fixture.luau."
		expect(markdown):toContain "| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |\n| fixture |"
	end)

	it("Studio parity rejects different intermediate states with equal final states", function()
		local ok = pcall(
			Checkpoints.match,
			"fixture",
			{ "closed", "open", "closed" },
			{ "closed", "missing", "closed" }
		)
		expect(ok):toBe(false)
		local count = pcall(Checkpoints.match, "fixture", { "closed" }, { "closed", "closed" })
		expect(count):toBe(false)
	end)

	it("checkpoint failure releases the scene and world", function()
		local world = Headless.create()
		local stopped, disposed = false, false
		local dispose = world.dispose
		world.dispose = function()
			disposed = true
			dispose()
		end
		local broken: Types.Workload = {
			id = "broken",
			iterations = 1,
			what = "checkpoint cleanup fixture",
			prepare = function(): Types.Scene
				return {
					step = function() error("fixture step failed", 0) end,
					snapshot = function(): string return "mounted" end,
					stop = function() stopped = true end,
				}
			end,
		}
		local ok = pcall(function() Checkpoints.collect(broken, world, "plain") end)
		expect(ok):toBe(false)
		expect(stopped):toBe(true)
		expect(disposed):toBe(true)
	end)

	it(
		"plain keyboard activation follows selection, ignores disabled controls and text editing, and cleans up",
		function()
			local world = Headless.create { lane = "plain" }
			local gui = world.new "GuiService"
			world.guiService = gui
			local before = world.census()
			local calls = 0
			local stop = S.mount(
				world,
				"plain",
				function(): Types.Node error("plain fixture entered Facet", 0) end,
				function(screen)
					S.button(world, screen, "KeyboardTarget", "Activate", function()
						calls += 1
					end)
					S.create(world, "TextBox", "Field", screen)
				end
			)
			local button = S.find(world, "KeyboardTarget")
			local context = S.find(world, "PlainKeyboardActivation")
			local action = assert(context:FindFirstChild "Activate")
			local keys: { string } = {}
			for _, binding in action:GetChildren() do
				table.insert(keys, tostring(binding.KeyCode))
			end
			table.sort(keys)
			expect(context.Priority):toBe(5000)
			expect(table.concat(keys, ",")):toBe "Enum.KeyCode.Return,Enum.KeyCode.Space"
			gui.SelectedObject = button
			expect(context.Enabled):toBe(true)
			expect(S.observe(world, {})):toBe "selected=KeyboardTarget\ninputs=5000:Return+Space"
			world.fire(action, "Pressed")
			expect(calls):toBe(1)
			local field = S.find(world, "Field")
			field:CaptureFocus()
			world.fire(action, "Pressed")
			expect(calls):toBe(1)
			field:ReleaseFocus()
			button.Interactable = false
			world.fire(action, "Pressed")
			expect(calls):toBe(1)
			stop()
			expect(world.census().live):toBe(before.live)
			expect(world.census().connections):toBe(before.connections)
			gui:Destroy()
			world.dispose()
		end
	)

	it("the plain lane world raises when a plain path reads a library field", function()
		local world = Headless.create { lane = "plain" }
		local reads: { () -> unknown } = {
			function(): unknown return world.Facet end,
			function(): unknown return world.Compose end,
			function(): unknown return world.runtime end,
			function(): unknown return world.Host end,
			function(): unknown return world.UI end,
			function(): unknown return world.motion end,
		}
		for _, read in reads do
			expect(pcall(read)):toBe(false)
		end
		expect(world.key == nil and world.drag == nil and world.guiService == nil):toBe(true)
		world.dispose()
		local facet = Headless.create { lane = "facet" }
		expect(facet.UI ~= nil and facet.Compose ~= nil and facet.motion.dialog.enter > 0):toBe(true)
		facet.dispose()
	end)

	it("the plain theme paints controls with its own StyleSheet and neutral values", function()
		local world = Headless.create { native = true, lane = "plain" }
		local before = world.census()
		local extra: Types.Node? = nil
		local stop = S.mount(
			world,
			"plain",
			function(): Types.Node error("plain fixture entered Facet", 0) end,
			function(screen, sheet)
				S.text(world, screen, "Note", "Hello", nil, "caption")
				S.button(world, screen, "Go", "Go", function() end)
				extra = Theme.rule(world, assert(sheet), ".pl-extra", { TextColor3 = Theme.token "accent" })
			end
		)
		for _ = 1, 30 do
			world.frame()
		end
		local sheet = assert(S.find(world, "Comparison"):FindFirstChildWhichIsA "StyleSheet")
		local highest = 0
		for _, rule in sheet:GetChildren() do
			expect(string.find(tostring(rule.Selector), "facet", 1, true)):toBe(nil)
			local priority = rule.Priority
			if type(priority) == "number" and rule ~= extra then highest = math.max(highest, priority) end
		end
		local added = assert(extra)
		local priority = added.Priority
		expect(type(priority) == "number" and priority > highest):toBe(true)
		expect(added:GetPropertyTransitions().TextColor3):toBe "$motionNormal"
		expect(S.observe(world, { "Note" })):toContain "Note: shown text=Hello ink=158,165,182 alpha=0.000 size=16.0 font=BuilderSans/Regular/Normal bgAlpha=1.000"
		world.poke(S.find(world, "Go"), "GuiState", world.types.Enum.GuiState.Hover)
		world.frame(Theme.paint.hover + 0.05)
		expect(S.observe(world, { "Go" })):toContain "Go: shown text=Go ink=236,239,245 alpha=0.000 size=18.0 font=BuilderSans/Regular/Normal bgAlpha=0.000 bg=49,54,69"
		stop()
		world.frame()
		expect(world.census().live):toBe(before.live)
		expect(world.census().connections):toBe(before.connections)
		world.dispose()
	end)

	it("plain readout reservations reset when native typography changes", function()
		local world = Headless.create()
		local label = S.text(world, world.target, "Readout", "a\u{e9}1", true)
		label.TextSize = 28
		local constraint = assert(label:FindFirstChildWhichIsA "UISizeConstraint")
		S.setText(world, label, "123")
		expect(S.vector2(world, constraint.MinSize).X):toBe(56)
		label.TextSize = 14
		expect(S.vector2(world, constraint.MinSize).X):toBe(0)
		S.setText(world, label, "a\u{e9}1")
		S.setText(world, label, "123")
		expect(S.vector2(world, constraint.MinSize).X):toBe(28)
		label:Destroy()
		world.dispose()
	end)

	it("inventory parity rejects an activation that does not reach either lane", function()
		local subject = workload "inventory-500"
		local lanes: { Types.Lane } = { "plain", "facet" }
		for _, lane in lanes do
			assert(lane == "plain" or lane == "facet")
			local world = Headless.create { lane = lane }
			world.fire = function() end
			local scene = subject.prepare(world, lane)
			scene.step(1)
			local ok = pcall(scene.snapshot)
			expect(ok):toBe(false)
			scene.stop()
			world.dispose()
		end
	end)

	it("short toast expiry keeps one-shot expiry and teardown in both lanes", function()
		local subject = workload "toast-stream-4"
		local lanes: { Types.Lane } = { "plain", "facet" }
		for _, lane in lanes do
			assert(lane == "plain" or lane == "facet")
			local world = Headless.create { lane = lane }
			world.toastDuration = 0.05
			local before = world.census()
			local scene = subject.prepare(world, lane)
			scene.step(1)
			expect(scene.snapshot()):toContain "Reward 1"
			scene.step(2)
			local expired = scene.snapshot()
			expect(string.find(expired, "Reward", 1, true)):toBe(nil)
			expect(expired):toContain "ToastRow: absent"
			scene.stop()
			world.dispose()
			expect(world.census().live <= before.live):toBe(true)
			expect(world.census().connections <= before.connections):toBe(true)
		end
	end)

	it("headless native selection is enabled only for the grid walk", function()
		for _, subject in Workloads.all do
			local enabled = subject.nativeSelection == true
			expect(enabled):toBe(subject.id == "gamepad-grid-6x6")
		end
		local world = Headless.create()
		expect(world.key == nil and world.guiService == nil):toBe(true)
		world.dispose()
	end)

	it("headless D-pad input moves native selection through every grid cell in both lanes", function()
		local subject = workload "gamepad-grid-6x6"
		local lanes: { Types.Lane } = { "plain", "facet" }
		for _, lane in lanes do
			assert(lane == "plain" or lane == "facet")
			local world = Headless.create { native = true, gamepad = subject.nativeSelection, lane = lane }
			local before = world.census()
			local scene = subject.prepare(world, lane)
			for _ = 1, Headless.SETTLE_FRAMES do
				world.frame()
			end
			local gui = assert(world.guiService)
			local delivered = 0
			local connection = assert(world.inputService).InputBegan:Connect(function(value: unknown)
				local event = Roblox.assertInstance(value)
				expect(event.UserInputType == world.types.Enum.UserInputType.Gamepad1):toBe(true)
				delivered += 1
			end)
			expect(string.match(scene.snapshot(), "^[^\n]*")):toBe "1"
			local expected = 1
			for index = 1, subject.iterations do
				local previous = gui.SelectedObject
				scene.step(index)
				expected += if (index - 1) % 6 == 5 then 6 elseif math.floor((index - 1) / 6) % 2 == 0 then 1 else -1
				expect(string.match(scene.snapshot(), "^[^\n]*")):toBe(tostring(expected))
				expect(gui.SelectedObject ~= nil and gui.SelectedObject ~= previous):toBe(true)
			end
			expect(delivered):toBe(subject.iterations)
			connection:Disconnect()
			scene.stop()
			expect(world.census().live):toBe(before.live)
			expect(world.census().connections):toBe(before.connections)
			world.dispose()
		end
	end)

	it("grid parity rejects dropped D-pad input in both lanes", function()
		local subject = workload "gamepad-grid-6x6"
		local lanes: { Types.Lane } = { "plain", "facet" }
		for _, lane in lanes do
			assert(lane == "plain" or lane == "facet")
			local world = Headless.create { native = true, gamepad = subject.nativeSelection, lane = lane }
			local scene = subject.prepare(world, lane)
			world.key = function() end
			scene.step(1)
			expect(pcall(scene.snapshot)):toBe(false)
			scene.stop()
			world.dispose()
		end
	end)

	it("all workloads have a Studio path and the eight game tasks are registered", function()
		expect(next(Unsupported) == nil):toBe(true)
		for _, id in
			{
				"gamepad-grid-6x6",
				"input-type-switch-20",
				"phone-rotation-hub",
				"text-size-preference-50",
				"localized-text-swap-50",
				"hud-composition-step-down",
				"drag-reorder-100",
				"modal-on-modal",
			}
		do
			expect(workload(id).iterations > 0):toBe(true)
		end
	end)
end)
return nil
