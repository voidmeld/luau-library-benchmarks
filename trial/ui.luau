--!strict
--!optimize 2
local process = require "@lute/process"
local Lute = require "@verify/src/lute"
local Headless = require "./headless"
local Workloads: any = require "./workloads"
local label, id, mode, count = process.args[2], process.args[3], process.args[4], tonumber(process.args[5]) or 15
local clock = os.clock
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
local order: { any } = if (tonumber(process.args[6]) or 0) % 2 == 0 then { "plain", "facet" } else { "facet", "plain" }
sample "plain"
sample "facet"
if mode == "alloc" then
	for index = 1, 40 do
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
