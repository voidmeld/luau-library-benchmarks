--!strict
--!optimize 2
local process = require "@lute/process"
local fs = require "@std/fs"
local Lute = require "@verify/src/lute"
local Environment = require "./cost-model"
local Frameworks = require "./harness/frameworks"
local Upstream = require "./harness/upstream"
local Workloads = require "./workloads"
local Sources = require "../sources"

local id, mode, count, seed, out = process.args[2], process.args[3], tonumber(process.args[4]) or 10, tonumber(process.args[5]) or 0, process.args[6]
local variants = string.split(process.args[7] or "compose-old,compose", ",")
Upstream.setMode "like-for-like"
if mode == "blocks" then (Upstream :: any).setCounting(true) end
local grab: ((string) -> ())? = nil
local lane: any
for _, framework in Frameworks.available() do
	if framework.name == "compose" then lane = framework end
end
local workload: any
for _, candidate in Workloads.all do
	if candidate.id == id then workload = candidate end
end
assert(workload, "no workload " .. id)
local case = workload.cases.compose
local current = Sources.root "compose"

local function open(variant: string, cold: boolean): any
	local environment = Environment.create()
	local loader = Upstream.create(environment)
	local root = Sources.root(variant)
	environment.load = function(path: string): any
		if path:sub(1, #current) == current then
			path = root .. path:sub(#current + 1)
		end
		return loader.load(path)
	end
	environment.callback = Upstream.callback
	environment.entries = Upstream.entries
	local loaded = if cold then { library = nil, extras = {} } else lane.load(environment)
	environment.drain()
	return { environment = environment, loaded = loaded }
end

local cold = id == "library-load"
local sessions: { [string]: any } = {}
local clock = os.clock
local quiet = false

local function sample(variant: string): (number, number, any)
	local opened = if cold then open(variant, true) else sessions[variant]
	if opened == nil then
		opened = open(variant, false)
		sessions[variant] = opened
	end
	local environment = opened.environment
	local context: any = { env = environment, library = opened.loaded.library, extras = opened.loaded.extras, container = environment.container() }
	local state = case.prepare(context)
	environment.drain()
	environment.resetCounters()
	Lute.memory.settle { cycles = 2 }
	if quiet then
		local rising, last = 0, gcinfo()
		while rising < 3000 do
			local waste = buffer.create(1024)
			local now = gcinfo()
			rising = if now >= last and buffer.len(waste) > 0 then rising + 1 else 0
			last = now
		end
	end
	local heap = gcinfo()
	if grab then grab "before" end
	local before = clock()
	for _ = 1, workload.iterations do
		case.run(state, context)
	end
	environment.drain()
	local elapsed = clock() - before
	if grab then grab "after" end
	heap = gcinfo() - heap
	local counters = environment.counters()
	case.release(state, context)
	environment.drain()
	return elapsed * 1e6, heap, counters
end

local n = #variants
if mode == "time" then
	local times: { [string]: { number } } = {}
	for index = 1, n do times[variants[index]] = {} end
	for index = 0, n - 1 do
		sample(variants[(index + seed) % n + 1])
	end
	local warm = math.max(3, workload.warmup)
	for round = 1, count + warm do
		local shift = round + seed
		local backwards = (round // n) % 2 == 1
		for index = 0, n - 1 do
			local slot = if backwards then n - 1 - index else index
			local variant = variants[(slot + shift) % n + 1]
			local elapsed = sample(variant)
			if round > warm then
				table.insert(times[variant], elapsed)
			end
		end
	end
	for _, values in times do
		for at, value in values do
			values[at] = math.round(value * 10) / 10
		end
	end
	print("RESULT " .. Lute.encode({ kind = "direct", id = id, seed = seed, quiet = quiet, times = times } :: any))
elseif mode == "alloc" then
	local ballast = table.create(64)
	quiet = true
	local results: any = {}
	for _, variant in variants do sample(variant); sample(variant) end
	for index = 1, 20 do ballast[index] = buffer.create(16 * 1024 * 1024) end
	for _, variant in variants do
		local heaps, seen = {}, {}
		for index = 1, count do
			local _, heap, counters = sample(variant)
			heaps[index] = heap
			seen[index] = counters
		end
		results[variant] = { heapKb = heaps, counters = seen[count] }
	end
	assert(#ballast == 20)
	print("RESULT " .. Lute.encode({ kind = "scene-alloc", id = id, alloc = results } :: any))
elseif mode == "blocks" then
	local up: any = Upstream
	sample(variants[1])
	local result: any = {}
	for _, variant in variants do
		sample(variant)
		sample(variant)
		local before: { number }, after: { number } = {}, {}
		grab = function(into: string)
			if into == "before" then before = table.clone(up.counts) else after = table.clone(up.counts) end
		end
		sample(variant)
		grab = nil
		local seen: { [string]: number } = {}
		local total = 0
		local root = Sources.root(variant)
		for at, value in after do
			local delta = value - (before[at] or 0)
			if delta > 0 then
				seen[(up.labels[at]:sub(#root + 6))] = delta
				total += delta
			end
		end
		result[variant] = { total = total, blocks = seen }
	end
	fs.writeStringToFile(out, Lute.encode({ id = id, blocks = result } :: any))
end
return nil
