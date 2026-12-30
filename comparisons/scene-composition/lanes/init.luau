--!strict
--!optimize 2

local Roact = require "@self/roact"
local Seam = require "@self/seam"
local Signals = require "@self/signals"
local ReactReflex = require "@self/react-reflex"
local FusionCharm = require "@self/fusion-charm"

local Blend = require "@self/blend"
local Compose = require "@self/compose"
local Fusion = require "@self/fusion"
local React = require "@self/react"
local Vide = require "@self/vide"
local Workloads = require "@self/workloads"
local WorkloadTypes = require "@self/../workloads/types"
local Environment = require "@self/../cost-model"
local Sources = require "@self/../../sources"

local composeLoad = Workloads.include("compose", Compose.create)

local fusionRows: Workloads.Workaround = {
	workloads = Fusion.RETAINED_ROWS,
	note = Fusion.RETAINED_ROWS_NOTE,
	factory = function(environment: Environment.Environment) return Fusion.create(environment, nil, true) end,
}

local fusionCharmRows: Workloads.Workaround = {
	workloads = Fusion.RETAINED_ROWS,
	note = Fusion.RETAINED_ROWS_NOTE,
	factory = function(environment: Environment.Environment) return FusionCharm.create(environment, true) end,
}

type Load = (Environment.Environment) -> { library: unknown, extras: WorkloadTypes.Extras }
type Options = { source: string?, writesEveryValue: boolean? }

local function lane(name: string, what: string, load: Load, options: Options?)
	local chosen: Options = options or {}
	return {
		name = name,
		version = Sources.find(chosen.source or name).version,
		what = what,
		writesEveryValue = chosen.writesEveryValue == true,
		load = load,
	}
end

return {
	lane("blend", "Blend states, observables and computed pairs", Workloads.include("blend", Blend.create)),
	lane("compose", "Compose cells, formulas, keyed, show and springs", function(environment)
		composeLoad(environment)
		return { library = Compose.session(environment).library, extras = {} }
	end),
	lane(
		"fusion",
		"Fusion scoped values and Instances",
		Workloads.include("fusion", function(environment) return Fusion.create(environment) end, nil, fusionRows),
		{ writesEveryValue = true }
	),
	lane(
		"fusion-charm",
		"Fusion values subscribed to Charm atoms",
		Workloads.include(
			"fusion-charm",
			function(environment) return FusionCharm.create(environment) end,
			nil,
			fusionCharmRows
		),
		{ source = "charm" }
	),
	lane(
		"react",
		"React bindings, useState and ReactRoblox roots with synchronous commits",
		Workloads.include("react", function(environment) return React.create(environment) end)
	),
	lane(
		"react-reflex",
		"React with one Reflex producer and selector subscriptions",
		Workloads.include("react-reflex", function(environment) return ReactReflex.create(environment) end),
		{ source = "reflex" }
	),
	lane(
		"react-upstream",
		"Roblox React Lua bindings, useState and ReactRoblox roots with synchronous commits",
		Workloads.include("react-upstream", React.upstream)
	),
	lane(
		"roact",
		"Roact bindings, class components and fragments",
		Workloads.include("roact", Roact.create, Roact.unsupported),
		{ writesEveryValue = true }
	),
	lane("seam", "Seam scopes, values, computeds, ForPairs and springs", Workloads.include("seam", Seam.create)),
	lane(
		"signals",
		"Roblox signals, computeds and effects with a small host bridge",
		Workloads.include("signals", Signals.create, Signals.unsupported)
	),
	lane("vide", "Vide sources, values and scoped cleanup", Workloads.include("vide", Vide.create)),
}
