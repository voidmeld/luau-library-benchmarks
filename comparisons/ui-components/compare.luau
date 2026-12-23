--!strict

local fs = require "@std/fs"
local process = require "@lute/process"
local system = require "@lute/system"
local Lute = require "@verify/src/lute"
local Sources = require "../sources"
local Workloads = require "./workloads"
local Parity = require "./parity"
local Measure = require "./measure"
local Report = require "./report"
local Headless = require "./headless"
local Shards = require "./shards"

local USAGE =
	"usage: lute run comparisons/ui-components/compare.luau [--verify] [--filter text] [--out directory] [--shard index/count] [--weights path] [--record-weights path] [--merge directory...]"

local function git(arguments: { string }): string
	local argv = { "git" }
	for _, argument in arguments do
		table.insert(argv, argument)
	end
	local result = process.run(argv)
	return if result.ok then (result.stdout:gsub("%s+$", "")) else "unknown"
end

local function facetCommit(): string
	return Sources.find("facet").commit
end

local function publish(out: string, rows: { Report.Row }, revision: string, workloads: { Workloads.Workload })
	local descriptions: { Report.Description } = {}
	for _, workload in workloads do
		table.insert(descriptions, { id = workload.id, what = workload.what })
	end
	local markdown = Report.markdown(rows, revision, facetCommit(), descriptions, Headless.fallbacks())
	fs.writeStringToFile(out .. "/comparison.md", markdown)
	local summary = process.env.GITHUB_STEP_SUMMARY
	if summary ~= nil then
		fs.writeStringToFile(summary, (if fs.exists(summary) then fs.readFileToString(summary) else "") .. markdown)
	end
end

local function main(): number
	local out = "build/ui-components-comparison"
	local filter: string? = nil
	local verify = false
	local shard: Shards.Shard? = nil
	local weights: string? = nil
	local record: string? = nil
	local merged: { string } = {}
	local index = 2
	while index <= #process.args do
		local option = process.args[index]
		if option == "--verify" then
			verify = true
		elseif option == "--merge" then
			while process.args[index + 1] ~= nil and string.sub(process.args[index + 1], 1, 2) ~= "--" do
				index += 1
				table.insert(merged, process.args[index])
			end
			assert(#merged > 0, "--merge needs shard output directories")
		elseif
			option == "--out"
			or option == "--filter"
			or option == "--shard"
			or option == "--weights"
			or option == "--record-weights"
		then
			index += 1
			local value = assert(process.args[index], "missing value for " .. option)
			if option == "--out" then
				out = value
			elseif option == "--filter" then
				filter = value
			elseif option == "--shard" then
				shard = Shards.parse(value)
			elseif option == "--weights" then
				weights = value
			else
				record = value
			end
		else
			error(USAGE, 0)
		end
		index += 1
	end
	assert(#merged == 0 or (shard == nil and not verify), "--merge cannot be combined with --shard or --verify")
	fs.createDirectory(out, { makeParents = true })
	local matching: { Workloads.Workload } = {}
	local positions: { [string]: number } = {}
	for _, workload in Workloads.all do
		if filter == nil or workload.id:find(filter, 1, true) ~= nil then
			table.insert(matching, workload)
			positions[workload.id] = #matching
		end
	end
	assert(#matching > 0, "no workload matches the filter")
	if #merged > 0 then
		local saved: { Shards.Saved } = {}
		for _, directory in merged do
			local path = directory .. "/report.json"
			table.insert(saved, Shards.decode(Lute.parse(fs.readFileToString(path)), path))
		end
		local ids: { string } = {}
		for _, workload in matching do
			table.insert(ids, workload.id)
		end
		local report = Shards.merge(saved, ids)
		fs.writeStringToFile(out .. "/report.json", Lute.encode {
			schema = "ui-components/1",
			complete = report.complete,
			revision = report.revision,
			status = report.status,
			environment = report.environment,
			facet = report.facet,
			loaderFallbacks = report.loaderFallbacks,
			shards = merged,
			workloads = report.workloads,
			measurements = report.measurements,
			rows = report.rows,
		} .. "\n")
		fs.writeStringToFile(
			out .. "/parity.json",
			Lute.encode { passed = #matching, failures = {}, loaderFallbacks = report.loaderFallbacks } .. "\n"
		)
		publish(out, report.rows, report.revision, matching)
		print(("merge: %d workloads from %d shards; reports in %s"):format(#matching, #merged, out))
		return 0
	end
	local selected: { Workloads.Workload } = matching
	if shard ~= nil then
		local ids: { string } = {}
		for _, workload in matching do
			table.insert(ids, workload.id)
		end
		local chosen = Shards.pick(ids, Shards.readWeights(weights), shard)
		selected = {}
		for _, workload in matching do
			if chosen[workload.id] then
				table.insert(selected, workload)
			end
		end
		print(("shard %d/%d: %d of %d workloads"):format(shard.index, shard.count, #selected, #matching))
	end
	local seconds: { [string]: number } = {}
	local failures: { { workload: string, problem: string } } = {}
	for _, workload in selected do
		local started = os.clock()
		local ok, problem = pcall(Parity, workload)
		seconds[workload.id] = os.clock() - started
		print(("parity: %s %s"):format(if ok then "passed" else "failed", workload.id))
		if not ok then
			print(tostring(problem))
			table.insert(failures, { workload = workload.id, problem = tostring(problem) })
		end
	end
	fs.writeStringToFile(
		out .. "/parity.json",
		Lute.encode { passed = #selected - #failures, failures = failures, loaderFallbacks = Headless.fallbacks() }
			.. "\n"
	)
	if #failures > 0 then
		print(("parity: %d of %d workloads failed"):format(#failures, #selected))
		return 1
	end
	print(("parity: %d workloads passed"):format(#selected))
	if verify then
		return 0
	end
	local revision = git { "rev-parse", "HEAD" }
	local cpus = system.cpus()
	local rows: { Report.Row } = {}
	local measured: { string } = {}
	local evidence: { Measure.Evidence } = {}
	local function save(complete: boolean)
		fs.writeStringToFile(out .. "/report.json", Lute.encode {
			schema = "ui-components/1",
			complete = complete,
			revision = revision,
			status = git { "status", "--porcelain" },
			environment = {
				os = system.os,
				architecture = system.arch,
				threads = system.threadCount(),
				cpu = if #cpus > 0 then cpus[1].model else "unknown",
			},
			facet = facetCommit(),
			loaderFallbacks = Headless.fallbacks(),
			shard = if shard ~= nil then `{shard.index}/{shard.count}` else nil,
			workloads = measured,
			measurements = evidence,
			rows = rows,
		} .. "\n")
	end
	save(false)
	for _, workload in selected do
		print("measure: " .. workload.id)
		local started = os.clock()
		local result = Measure(workload, positions[workload.id])
		seconds[workload.id] += os.clock() - started
		table.insert(evidence, result)
		table.insert(measured, workload.id)
		if result.problem ~= nil then
			save(false)
			print("measure: invalid measurement: " .. result.problem)
			return 1
		end
		for _, row in result.rows do
			table.insert(rows, row)
		end
		save(false)
	end
	save(true)
	if record ~= nil then
		local recorded = Shards.readWeights(record)
		for id, elapsed in seconds do
			recorded[id] = math.round(elapsed * 1000000)
		end
		fs.writeStringToFile(record, Lute.encode(recorded) .. "\n")
	end
	if shard == nil then
		publish(out, rows, revision, selected)
	end
	print(("measure: %d workloads; reports in %s"):format(#selected, out))
	return 0
end

process.exit(main())
