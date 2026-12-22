--!strict
--!optimize 2
local process = require "@lute/process"
local Lute = require "@verify/src/lute"
local Headless = require "./headless"
local Workloads: any = require "./workloads"
local label, id, mode, count = process.args[2], process.args[3], process.args[4], tonumber(process.args[5]) or 15
local clock = os.clock
local alone = id:sub(1, 6) == "trial-"
local ballast: { buffer } = {}
local workload: any
for _, candidate in Workloads.all do
	if candidate.id == id then
		workload = candidate
	end
end
local function sample(lane: any): (number, number)
	local native = workload.nativeSelection == true
	local world = Headless.create { native = native, gamepad = native, lane = lane }
	local scene = workload.prepare(world, lane)
	for _ = 1, Headless.SETTLE_FRAMES do
		world.frame()
	end
	Lute.memory.settle { cycles = 2 }
	if mode == "alloc" then
		local rising, last = 0, gcinfo()
		while rising < 3000 do
			local waste = buffer.create(1024)
			local now = gcinfo()
			rising = if now >= last and buffer.len(waste) > 0 then rising + 1 else 0
			last = now
		end
	end
	local heap = gcinfo()
	local before = clock()
	for step = 1, workload.iterations do
		scene.step(step)
	end
	local elapsed = clock() - before
	heap = gcinfo() - heap
	scene.stop()
	world.dispose()
	return math.round(elapsed * 1e7) / 10, heap
end
if mode == "heap" then
	local mounted, teardown, connections, objects = {}, {}, {}, {}
	for round = 1, 4 do
		local native = workload.nativeSelection == true
		local world = Headless.create { native = native, gamepad = native, lane = "facet" :: any }
		local before = world.census()
		local measured = Lute.memory.measure({
			setup = function()
				local scene = workload.prepare(world, "facet")
				for _ = 1, Headless.SETTLE_FRAMES do
					world.frame()
				end
				return scene
			end,
			run = function(scene: any)
				for step = 1, workload.iterations do
					scene.step(step)
				end
				local after = world.census()
				connections[round], objects[round] = after.connections - before.connections, after.live - before.live
			end,
			teardown = function(scene: any)
				scene.stop()
			end,
			iterations = 1,
		}, { cycles = 8, maxAllocations = 1000000, deadlineSeconds = 60 })
		local left = world.census()
		assert(left.connections == before.connections, "connections stayed after teardown")
		world.dispose()
		mounted[round], teardown[round] = measured.mountedKb, measured.teardownRetainedKb
	end
	print("RESULT " .. Lute.encode({ kind = "ui-heap", id = id, label = label, mounted = mounted, teardown = teardown, connections = connections, objects = objects } :: any))
	return nil
end
local order: { any } = if (tonumber(process.args[6]) or 0) % 2 == 0 then { "plain", "facet" } else { "facet", "plain" }
if alone then
	order = { "facet" }
else
	sample "plain"
end
sample "facet"
if mode == "alloc" then
	for index = 1, 80 do
		ballast[index] = buffer.create(16 * 1024 * 1024)
	end
end
local times: { [string]: { number } }, heaps: { [string]: { number } } = {}, {}
for _, lane in order do
	times[lane], heaps[lane] = {}, {}
	sample(lane)
	sample(lane)
	for index = 1, count do
		times[lane][index], heaps[lane][index] = sample(lane)
	end
end
print("RESULT " .. Lute.encode({ kind = "ui-" .. mode, id = id, label = label, times = times, heaps = if mode == "alloc" then heaps else nil } :: any))
assert(#ballast >= 0)
return nil
