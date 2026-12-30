--!strict

local Memory = require "./scene-composition/studio/memory"
local Settings = require "./memory-settings"
local StudioVerify = require "./studio-verify"
local Roblox = StudioVerify.Roblox

local SAMPLES = 5

local function digest(text: string): string
	local first, second = 2166136261, 5381
	for index = 1, #text do
		local byte = string.byte(text, index)
		first = bit32.bxor(first, byte) * 16777619 % 4294967296
		second = (second * 33 + byte) % 4294967296
	end
	return ("%08x%08x:%d"):format(first, second, #text)
end
export type Sample = number
export type Result = {
	samples: { Sample },
	repeats: number,
	snapshot: string,
	profile: string,
	mounted: { number },
	teardown: { number },
}
export type Case<L> = {
	workload: string,
	lane: L,
	iterations: number,
	unsupported: string?,
	run: (samples: number) -> Result,
}
local Profile = require "./scene-composition/studio/profile"
local function sample(
	count: number,
	warmup: number,
	limit: number,
	cold: boolean,
	first: boolean,
	lifecycle: (boolean) -> number
): ({ number }, number)
	local samples: { number } = {}
	local estimate, wall = 0, 0
	for _ = 1, warmup do
		local started = os.clock()
		estimate = math.max(estimate, lifecycle(first))
		wall = math.max(wall, os.clock() - started)
		if wall > Settings.studioBudgetSeconds / 2 then break end
	end
	local repeats = if cold
		then 1
		else math.clamp(
			math.ceil(5000 / math.max(estimate, Profile.RESOLUTION / 2)),
			1,
			math.clamp(math.floor(Settings.studioSampleWallSeconds / math.max(wall, 0.001)), 1, limit)
		)
	local measuring = os.clock()
	for index = 1, count do
		local sum = 0
		for pass = 1, repeats do
			sum += lifecycle(if first then index == 1 and pass == 1 else index == count and pass == repeats)
		end
		table.insert(samples, sum / repeats)
		if
			index < count
			and #samples >= Settings.studioTimingMinimum
			and os.clock() - measuring > Settings.studioBudgetSeconds
		then
			if not first then lifecycle(true) end
			break
		end
	end
	return samples, repeats
end

local function entry<L>(list: () -> { Case<L> }, TIMEOUT_SECONDS: number): StudioVerify.CaseEntryFactory
	local factory: StudioVerify.CaseEntryFactory = function(host)
		local cases: { StudioVerify.NamedCase } = {}
		for _, case in list() do
			if case.unsupported ~= nil then continue end
			local id = case.workload .. "/" .. tostring(case.lane)
			table.insert(cases, {
				id = id,
				name = id,
				timeoutSeconds = TIMEOUT_SECONDS,
				run = function(context: StudioVerify.Context)
					local result = case.run(SAMPLES)
					local timing: "observed" = "observed"
					context:measure(tostring(case.lane), id, {
						samples = result.samples,
						unit = "microseconds",
						context = { environment = "studio-client", signal = "luau-profiler", timing = timing },
					}, { unit = "microseconds", minimumSamples = Settings.studioTimingMinimum, measureOnly = true })
					for _, metric in
						{
							{ name = "mounted", samples = result.mounted },
							{ name = "teardown", samples = result.teardown },
						}
					do
						context:measure(tostring(case.lane), id .. "/memory/" .. metric.name, {
							samples = metric.samples,
							unit = "KiB",
							context = { environment = Memory.METHOD, signal = metric.name, timing = timing },
						}, { unit = "KiB", minimumSamples = Memory.MINIMUM, measureOnly = true })
					end
					context:attach("snapshot.txt", "text/plain", digest(result.snapshot))
					context:attach(
						"profile.txt",
						"text/plain",
						("repeats %d\n%s"):format(result.repeats, result.profile)
					)
				end,
			})
		end
		local runtime: string = host
		local environment: { [string]: string } = { runtime = runtime }
		if host ~= "simulator" then
			local engine = Roblox.experienceHost.nativeEngine()
			environment.context = engine.context
			environment.version = engine.version
			environment.studio = tostring(engine.studio)
		end
		return {
			cases = cases,
			now = os.clock,
			options = { executor = host, capabilities = {}, environment = environment },
		}
	end

	return factory
end

return { sample = sample, entry = entry }
