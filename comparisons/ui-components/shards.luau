--!strict

local Report = require "./report"
local Shards = require "../studio-shards"

export type Shard = { index: number, count: number }
export type Saved = {
	complete: boolean,
	revision: string,
	status: string,
	facet: string,
	environment: unknown,
	loaderFallbacks: { string },
	workloads: { string },
	measurements: { unknown },
	rows: { Report.Row },
}

local function parse(text: string): Shard
	local index, count = tonumber(string.match(text, "^(%d+)/")), tonumber(string.match(text, "/(%d+)$"))
	assert(
		index ~= nil and count ~= nil and index >= 1 and index <= count,
		"--shard must be index/count with 1 <= index <= count"
	)
	return { index = index, count = count }
end

local function pick(ids: { string }, weights: { [string]: number }, shard: Shard): { [string]: true }
	local groups: { Shards.Group } = {}
	for _, id in ids do
		table.insert(groups, { workload = id, ids = { id } })
	end
	local chosen: { [string]: true } = {}
	for _, id in Shards.plan(groups, weights, shard.count)[shard.index] or {} do
		chosen[id] = true
	end
	return chosen
end

local function object(value: unknown, what: string): { [unknown]: unknown }
	assert(type(value) == "table", what .. " must be an object")
	local record: { [unknown]: unknown } = {}
	if type(value) == "table" then
		for key, item in value do
			record[key] = item
		end
	end
	return record
end

local function field(record: { [unknown]: unknown }, key: string, kind: string, path: string): unknown
	local value = record[key]
	assert(type(value) == kind, ("%s: %s must be a %s"):format(path, key, kind))
	return value
end

local function text(record: { [unknown]: unknown }, key: string, path: string): string
	local value = field(record, key, "string", path)
	return if type(value) == "string" then value else ""
end

local function number(record: { [unknown]: unknown }, key: string, path: string): number
	local value = field(record, key, "number", path)
	return if type(value) == "number" then value else 0
end

local function list(record: { [unknown]: unknown }, key: string, path: string): { unknown }
	local value = object(field(record, key, "table", path), path .. ": " .. key)
	local items: { unknown } = {}
	for position = 1, #value do
		table.insert(items, value[position])
	end
	return items
end

local function strings(record: { [unknown]: unknown }, key: string, path: string): { string }
	local items: { string } = {}
	for _, item in list(record, key, path) do
		assert(type(item) == "string", ("%s: %s must hold strings"):format(path, key))
		table.insert(items, item)
	end
	return items
end

local function decode(encoded: unknown, path: string): Saved
	local value = object(encoded, path .. ": report")
	assert(value.schema == "ui-components/1", path .. ": report schema must be ui-components/1")
	local rows: { Report.Row } = {}
	for _, entry in list(value, "rows", path) do
		local item = object(entry, path .. ": row")
		table.insert(rows, {
			workload = text(item, "workload", path),
			iterations = number(item, "iterations", path),
			lane = text(item, "lane", path),
			microseconds = number(item, "microseconds", path),
			lowest = number(item, "lowest", path),
			highest = number(item, "highest", path),
			mountedKb = number(item, "mountedKb", path),
			teardownKb = number(item, "teardownKb", path),
			writes = number(item, "writes", path),
			created = number(item, "created", path),
		})
	end
	return {
		complete = field(value, "complete", "boolean", path) == true,
		revision = text(value, "revision", path),
		status = text(value, "status", path),
		facet = text(value, "facet", path),
		environment = value.environment,
		loaderFallbacks = strings(value, "loaderFallbacks", path),
		workloads = strings(value, "workloads", path),
		measurements = list(value, "measurements", path),
		rows = rows,
	}
end

local function merge(saved: { Saved }, order: { string }): Saved
	assert(#saved > 0, "--merge needs shard output directories")
	local first = saved[1]
	local owners: { [string]: number } = {}
	local fallbacks: { [string]: true } = {}
	local environments: { unknown } = {}
	for index, shard in saved do
		assert(shard.complete, ("shard %d did not complete its measurements"):format(index))
		assert(
			shard.revision == first.revision and shard.facet == first.facet,
			("shard %d measured revision %s with Facet %s, shard 1 revision %s with Facet %s"):format(
				index,
				shard.revision,
				shard.facet,
				first.revision,
				first.facet
			)
		)
		for _, id in shard.workloads do
			assert(owners[id] == nil, ("workload %s ran in shards %d and %d"):format(id, owners[id] or 0, index))
			owners[id] = index
		end
		for _, name in shard.loaderFallbacks do
			fallbacks[name] = true
		end
		table.insert(environments, shard.environment)
	end
	local workloads: { string } = {}
	local measurements: { unknown } = {}
	local rows: { Report.Row } = {}
	for _, id in order do
		local owner = owners[id]
		assert(owner ~= nil, ("no shard measured workload %s"):format(id))
		owners[id] = nil
		table.insert(workloads, id)
		local shard = saved[owner]
		table.insert(measurements, shard.measurements[table.find(shard.workloads, id) or 0])
		for _, row in shard.rows do
			if row.workload == id then
				table.insert(rows, row)
			end
		end
	end
	local extra = next(owners)
	assert(extra == nil, ("shard %d measured unknown workload %s"):format(owners[extra or ""] or 0, extra or ""))
	local loaderFallbacks: { string } = {}
	for name in fallbacks do
		table.insert(loaderFallbacks, name)
	end
	table.sort(loaderFallbacks)
	return {
		complete = true,
		revision = first.revision,
		status = first.status,
		facet = first.facet,
		environment = environments,
		loaderFallbacks = loaderFallbacks,
		workloads = workloads,
		measurements = measurements,
		rows = rows,
	}
end

return { parse = parse, pick = pick, decode = decode, merge = merge, readWeights = Shards.readWeights }
