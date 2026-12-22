--!strict
local process = require "@lute/process"
local fs = require "@std/fs"
local Lute = require "@verify/src/lute"
local Upstream: any = require "../scene-composition/harness/upstream"
local Headless = require "./headless"
local Workloads: any = require "./workloads"
local result: any = {}
for index = 3, #process.args do
	for _, workload in Workloads.all do
		if workload.id == process.args[index] then
			for round = 1, 2 do
				local native = workload.nativeSelection == true
				local world = Headless.create { native = native, gamepad = native, lane = "facet" }
				local scene = workload.prepare(world, "facet")
				for _ = 1, Headless.SETTLE_FRAMES do world.frame() end
				local before = table.clone(Upstream.counts)
				for step = 1, workload.iterations do scene.step(step) end
				local total, seen = 0, {}
				for at, value in Upstream.counts do
					local delta = value - (before[at] or 0)
					if delta > 0 then
						total += delta
						local file = Upstream.labels[at]:match "@[^/]+/(.+):%d+%.%d+$" or Upstream.labels[at]
						seen[file] = (seen[file] or 0) + delta
					end
				end
				scene.stop()
				world.dispose()
				result[workload.id] = { total = total, files = seen }
			end
		end
	end
end
print("RESULT " .. Lute.encode({ kind = "count", label = process.args[2], result = result } :: any))
