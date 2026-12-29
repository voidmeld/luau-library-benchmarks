--!strict

local fs = require "@std/fs"
local process = require "@lute/process"
local Lute = require "@verify/src/lute"
local Verify = require "@verify/src/core"
local Broker = require "./scene-composition/studio/broker"
local Machine = require "./scene-composition/studio/report"
local Shards = require "./studio-shards"
local Sources = require "./sources"
return function(
	name: string,
	batches: number,
	groups: () -> { Shards.Group },
	verbatimModules: () -> { [string]: string },
	markdown: (Verify.Report, Machine.Machine) -> string,
	emulator: { WORKLOAD: string, start: (boolean) -> () }?
)
	local harness = "comparisons/" .. name
	local out = "build/" .. name .. "-studio"
	local caseIds: { string } = {}
	local shards = 1
	local weights: string? = harness .. "/studio-weights.json"
	local record: string? = nil
	local budgetMinutes = 40
	local ignoreBudget = false
	local index = 2
	while index <= #process.args do
		local option = process.args[index]
		if option == "--out" then
			index += 1
			out = assert(process.args[index], "missing value for --out")
		elseif option == "--case" then
			index += 1
			table.insert(caseIds, (assert(process.args[index], "missing value for --case")))
		elseif option == "--shards" then
			index += 1
			shards = assert(tonumber(process.args[index]), "--shards needs a count")
		elseif option == "--batches" then
			index += 1
			batches = assert(tonumber(process.args[index]), "--batches needs a count")
		elseif option == "--weights" then
			index += 1
			weights = assert(process.args[index], "missing value for --weights")
		elseif option == "--record-weights" then
			index += 1
			record = assert(process.args[index], "missing value for --record-weights")
		elseif option == "--budget-minutes" then
			index += 1
			budgetMinutes = assert(tonumber(process.args[index]), "--budget-minutes needs a number")
		elseif option == "--ignore-budget" then
			ignoreBudget = true
		else
			error(
				"usage: lute run comparisons/"
					.. name
					.. "/studio/run.luau [--out directory] [--case workload/lane]... [--shards count | --batches count] [--weights path] [--record-weights path] [--budget-minutes minutes] [--ignore-budget]",
				0
			)
		end
		index += 1
	end
	local synced = process.run { "lute", "run", "tools/sync-dependencies.luau", "--check" }
	assert(synced.ok, synced.stdout .. synced.stderr .. "\nRun lute run tools/sync-dependencies.luau")
	local status = process.run { "git", "status", "--porcelain" }
	assert(
		status.ok and string.match(status.stdout, "%S") == nil,
		"the Studio comparison requires a clean committed HEAD"
	)
	local report: Verify.Report
	local sequential = shards == 1 and batches > 1
	if (shards > 1 or sequential) and #caseIds == 0 then
		report = Shards.run {
			script = harness .. "/studio/run.luau",
			out = out,
			count = if sequential then batches else shards,
			sequential = sequential,
			groups = groups(),
			isolate = if emulator then { emulator.WORKLOAD } else nil,
			weights = weights,
			record = record,
			budgetSeconds = budgetMinutes * 60,
			ignoreBudget = ignoreBudget,
			id = name .. "-studio",
		}
	else
		if not fs.exists(out) then fs.createDirectory(out, { makeParents = true }) end
		if emulator then
			local gamepad = #caseIds == 0
			for _, id in caseIds do
				gamepad = gamepad or id:sub(1, #emulator.WORKLOAD + 1) == emulator.WORKLOAD .. "/"
			end
			emulator.start(gamepad)
		end
		Broker.install()
		report = Lute.platform.run({
			studioDevice = Machine.DEVICE,
			host = "studio",
			progressFile = out .. "/progress.jsonl",
			entry = harness .. "/studio/entry.luau",
			frameworkDirectory = Sources.root "verify",
			verbatim = verbatimModules(),
			context = "Client",
			caseIds = if #caseIds > 0 then caseIds else nil,
			deadlineSeconds = 14400,
		}).report
	end
	if not fs.exists(out) then fs.createDirectory(out, { makeParents = true }) end
	fs.writeStringToFile(out .. "/report.json", Lute.encode(report))
	fs.writeStringToFile(out .. "/studio.md", markdown(report, Machine.machine()))
	print(Verify.format(report))
	print("studio: wrote " .. out .. "/studio.md")
	return if report.passed == report.total then 0 else 1
end
