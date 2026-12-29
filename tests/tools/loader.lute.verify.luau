--!strict
local Test = require "../harness"
local Frameworks = require "../../comparisons/scene-composition/harness/frameworks"
local Environment = require "../../comparisons/scene-composition/cost-model"
local Upstream = require "../../comparisons/scene-composition/harness/upstream"
local luau = require "@lute/luau"
local ComposeCore = require "@compose/src/core"

local describe, it, expect = Test.describe, Test.it, Test.expect
describe("framework loader", function()
	it("comparison as-shipped mode adds no directive and like-for-like mode compiles at level 2", function()
		local source = "local function inlined() return debug.info(1, 'n') end local name = inlined() return name"
		expect(luau.load(Upstream.compile(source), "probe", { debug = debug })()):toBe "inlined"
		Upstream.setMode "like-for-like"
		local optimized = luau.load(Upstream.compile(source), "probe", { debug = debug })()
		Upstream.setMode "as-shipped"
		expect(optimized).never:toBe "inlined"
	end)

	it("runs library files in the Lute environment with their cost-model globals bound", function()
		local globals: { [string]: unknown } = Environment.create().globals
		local loaded = Upstream.prepare(
			"sharedHelper = function() return Instance end\nreturn function() return sharedHelper(), math.floor(2.5), script end",
			globals,
			"probe"
		)
		local bound = assert(loaded.bound)
		expect(table.find(bound, "Instance") ~= nil):toBe(true)
		expect(table.find(bound, "sharedHelper") ~= nil):toBe(true)
		expect(table.find(bound, "script") ~= nil):toBe(true)
		expect(table.find(bound, "math")):toBeNil()
		local boundary = luau.load(luau.compile "return ...", "reader-boundary")
		local reader: () -> (unknown, number, unknown) = boundary(Upstream.run(loaded, globals))
		local instance, floored, script = reader()
		expect(instance):toBe(globals.Instance)
		expect(floored):toBe(2)
		expect(script):toBe(globals.script)
		expect(debug.info(reader, "l")):toBe(2)
		expect(luau.load(luau.compile "return sharedHelper", "other")()):toBeNil()

		local fallback =
			Upstream.prepare("type function Echo(t) print(t) return t end\nreturn Instance, print", globals, "typed")
		expect(fallback.bound):toBeNil()
		local instanceAgain, printer = Upstream.run(fallback, globals)
		expect(instanceAgain):toBe(globals.Instance)
		expect(printer):toBe(globals.print)
	end)

	it("comparison lanes load once per process and Compose loads as it ships", function()
		local compose: Frameworks.Framework? = nil
		for _, candidate in Frameworks.available() do
			if candidate.name == "compose" then compose = candidate end
		end
		local lane = assert(compose)
		local first = Frameworks.open(lane)
		local second = Frameworks.open(lane)
		expect(second.environment):toBe(first.environment)
		expect(second.loaded.library):toBe(first.loaded.library)
		expect(first.loaded.library):toBe(ComposeCore)
		Frameworks.close(lane)
		expect(Frameworks.open(lane).environment == first.environment):toBe(false)
		Frameworks.close(lane)
		Upstream.setMode "like-for-like"
		local equalTerms = Frameworks.open(lane).loaded.library
		Frameworks.close(lane)
		Upstream.setMode "as-shipped"
		expect(equalTerms == ComposeCore):toBe(false)
	end)
end)
return nil
