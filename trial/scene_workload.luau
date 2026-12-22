--!strict
local json = require("@std/json")
local process = require("@std/process")
local Json = require("../tools/facet/lib/json")
local perf_runner = require("./perf_runner")
local perf_scenes = require("./perf_scenes")
local perf_profiles = require("./perf_profiles")
local id, label = process.args[2], process.args[3]
local profile = perf_profiles.get(perf_profiles.REFERENCE)
for _, scene in perf_scenes do
	if scene.name == id then
		for _ = 1, 3 do
			local total = Json.field(Json.field(perf_runner.runScene(scene :: any, profile), "phases"), "total")
			print("RESULT " .. json.serialize({
				kind = "scene",
				id = id,
				label = label,
				p50 = Json.numberField(total, "p50_ms"),
				p95 = Json.numberField(total, "p95_ms"),
			} :: any))
		end
	end
end
process.exit(0)
