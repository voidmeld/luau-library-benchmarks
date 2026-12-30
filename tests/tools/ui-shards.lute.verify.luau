--!strict
local Test = require "../harness"
local Workloads = require "../../comparisons/ui-components/workloads"
local Report = require "../../comparisons/ui-components/report"
local Shards = require "../../comparisons/studio-shards"
local UIShards = require "../../comparisons/ui-components/shards"
local Lute = require "@verify/src/lute"
local describe, it, expect = Test.describe, Test.it, Test.expect

describe("Studio batch plan", function()
	it("runs an isolated workload alone in the last batch", function()
		local groups = {
			{ workload = "gamepad-grid-6x6", ids = { "gamepad-grid-6x6/plain", "gamepad-grid-6x6/facet" } },
			{ workload = "drag-reorder-100", ids = { "drag-reorder-100/plain", "drag-reorder-100/facet" } },
			{ workload = "hud-60-frames", ids = { "hud-60-frames/plain", "hud-60-frames/facet" } },
		}
		local batches = Shards.plan(groups, {}, 2, { "gamepad-grid-6x6" })
		expect(#batches):toBe(3)
		expect(table.concat(batches[3], ",")):toBe "gamepad-grid-6x6/plain,gamepad-grid-6x6/facet"
		for index = 1, 2 do
			for _, id in batches[index] do
				expect(id:find("gamepad", 1, true)):toBe(nil)
			end
		end
	end)
end)

local function saved(revision: string, ids: { string }): UIShards.Saved
	local rows: { Report.Row } = {}
	local measurements: { unknown } = {}
	for _, id in ids do
		for _, lane in { "plain", "facet" } do
			table.insert(rows, {
				workload = id,
				iterations = 1,
				lane = lane,
				microseconds = 1,
				lowest = 1,
				highest = 1,
				mountedKb = 1,
				teardownKb = 0,
				writes = 1,
				created = 1,
			})
		end
		table.insert(measurements, { name = id })
	end
	return {
		complete = true,
		revision = revision,
		status = "",
		facet = "facet",
		environment = { os = "fixture" },
		loaderFallbacks = {},
		workloads = ids,
		measurements = measurements,
		rows = rows,
	}
end

local function roundTrip(report: UIShards.Saved, path: string): UIShards.Saved
	return UIShards.decode(
		Lute.parse(Lute.encode {
			schema = "ui-components/1",
			complete = report.complete,
			revision = report.revision,
			status = report.status,
			facet = report.facet,
			environment = report.environment,
			loaderFallbacks = report.loaderFallbacks,
			workloads = report.workloads,
			measurements = report.measurements,
			rows = report.rows,
		}),
		path
	)
end

describe("UI components shards", function()
	it("parses one shard of a count and rejects an index outside the count", function()
		local shard = UIShards.parse "2/6"
		expect(shard.index):toBe(2)
		expect(shard.count):toBe(6)
		for _, text in { "0/6", "7/6", "6", "a/b" } do
			expect(pcall(UIShards.parse, text)):toBe(false)
		end
	end)

	it("puts each workload in exactly one shard and balances recorded weights", function()
		local ids: { string } = {}
		for _, subject in Workloads.all do
			table.insert(ids, subject.id)
		end
		local weights: { [string]: number } = {}
		for _, id in ids do
			weights[id] = 1
		end
		weights[ids[1]], weights[ids[2]] = 1000, 1000
		local owners: { [string]: number } = {}
		local sizes: { number } = {}
		for index = 1, 6 do
			sizes[index] = 0
			for id in UIShards.pick(ids, weights, { index = index, count = 6 }) do
				expect(owners[id]):toBe(nil)
				owners[id] = index
				sizes[index] += 1
			end
		end
		for _, id in ids do
			expect(owners[id] ~= nil):toBe(true)
		end
		expect(owners[ids[1]] ~= owners[ids[2]]):toBe(true)
		expect(sizes[owners[ids[1]]]):toBe(1)
		expect(sizes[owners[ids[2]]]):toBe(1)
	end)

	it("merges shard reports in workload order through their encoded form", function()
		local first = roundTrip(saved("abc", { "c", "a" }), "first")
		local second = roundTrip(saved("abc", { "b" }), "second")
		local merged = UIShards.merge({ first, second }, { "a", "b", "c" })
		expect(table.concat(merged.workloads, ",")):toBe "a,b,c"
		local order: { string } = {}
		for _, row in merged.rows do
			table.insert(order, row.workload .. "/" .. row.lane)
		end
		expect(table.concat(order, ",")):toBe "a/plain,a/facet,b/plain,b/facet,c/plain,c/facet"
		expect(#merged.measurements):toBe(3)
	end)

	it("merge rejects missing, repeated, extra and incomplete workloads and mixed revisions", function()
		local order = { "a", "b" }
		local incomplete = saved("abc", { "b" })
		incomplete.complete = false
		for _, reports in
			{
				{ saved("abc", { "a" }) },
				{ saved("abc", { "a", "b" }), saved("abc", { "b" }) },
				{ saved("abc", { "a", "b", "c" }) },
				{ saved("abc", { "a" }), incomplete },
				{ saved("abc", { "a" }), saved("def", { "b" }) },
			}
		do
			expect(pcall(UIShards.merge, reports, order)):toBe(false)
		end
		expect(pcall(UIShards.decode, Lute.parse "{}", "empty")):toBe(false)
	end)
end)

return nil
