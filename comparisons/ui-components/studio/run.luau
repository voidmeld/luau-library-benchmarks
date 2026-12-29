--!strict

local fs = require "@std/fs"
local process = require "@lute/process"
local Emulator = require "./emulator"
local Report = require "./report"
local Shards = require "../../studio-shards"
local Workloads = require "../workloads"
local Sources = require "../../sources"
local StudioModules = require "../../studio-modules"
local UNSUPPORTED = require "./unsupported"

local HARNESS = "comparisons/ui-components"
local ENTRY = HARNESS .. "/studio/entry.luau"
local SHARED = {
	"comparisons/studio-measure.luau",
	"comparisons/scene-composition/studio/loader.luau",
	"comparisons/scene-composition/studio/profile.luau",
	"comparisons/scene-composition/studio/memory.luau",
	"comparisons/memory-settings.luau",
	"comparisons/sources.luau",
	"comparisons/studio-verify.luau",
	Sources.root "verify" .. "/src/lute/memory.luau",
}
local FACET = Sources.root "facet"

local logical, mount = StudioModules.logical, StudioModules.mount
local function verbatimModules(): { [string]: string }
	local verbatim: { [string]: string } = {}
	mount(verbatim, HARNESS, true)
	verbatim[logical(ENTRY)] = nil
	for _, path in SHARED do
		mount(verbatim, path)
	end
	mount(verbatim, FACET)
	verbatim["dependencies.lock"] = fs.readFileToString "dependencies.lock.luau"
	verbatim["pkg.lock"] = fs.readFileToString "pkg.lock.luau"
	StudioModules.resolveAliases(verbatim)
	return verbatim
end

local function groups(): { Shards.Group }
	local result: { Shards.Group } = {}
	for _, workload in Workloads.all do
		if UNSUPPORTED[workload.id] == nil then
			table.insert(result, { workload = workload.id, ids = { workload.id .. "/plain", workload.id .. "/facet" } })
		end
	end
	return result
end

local run = require "../../studio-run"
process.exit(run("ui-components", 2, groups, verbatimModules, Report.markdown, Emulator))
