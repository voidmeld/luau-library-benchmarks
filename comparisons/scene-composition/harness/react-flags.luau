--!strict

local FFLAGS: { [string]: boolean } = {
	ReactEnableAllocationTrims = true,
	ReactWorkLoopTrims = true,
	ReactCommitTraversalTrims = true,
	ReactSkipHostSiblingLookup = true,
	ReactEnableHookDoubleBuffering = true,
	ReactEnableNewTreeCleanupPath = true,
	ReactReentrantSafeSignals = true,
	ReactInstanceMapDisableErrorChecking = true,
	ReactInlineMergeLanes = true,
	ReactKeepSyncQueueOnError = true,
	ReactFixGetInstanceFromNode = true,
	ReactFixEagerReducerError = true,
	ReactFixStableKeyMutation = true,
	ReactIsolatedGlobalsEnabled = true,
}

local FINTS: { [string]: number } = {
	ReactDeletedTreeCleanUpLevel = 3,
}

local safeFlags = table.freeze {
	createGetFFlag = function(name: string, defaultValue: boolean?): () -> boolean
		local value = FFLAGS[name]
		local resolved = if value ~= nil then value else defaultValue == true
		return function(): boolean
			return resolved
		end
	end,
	createGetFInt = function(name: string, defaultValue: number?): () -> number
		local value = FINTS[name]
		local resolved = if value ~= nil then value else (defaultValue or 0)
		return function(): number
			return resolved
		end
	end,
	createGetFString = function(_name: string, defaultValue: string?): () -> string
		local resolved = defaultValue or ""
		return function(): string
			return resolved
		end
	end,
}

local function studioSource(): string
	local flagLines: { string } = {}
	local flagNames: { string } = {}
	for name in FFLAGS do
		table.insert(flagNames, name)
	end
	table.sort(flagNames)
	for _, name in flagNames do
		table.insert(flagLines, ("\t[%q] = %s,"):format(name, tostring(FFLAGS[name])))
	end
	local intLines: { string } = {}
	local intNames: { string } = {}
	for name in FINTS do
		table.insert(intNames, name)
	end
	table.sort(intNames)
	for _, name in intNames do
		table.insert(intLines, ("\t[%q] = %d,"):format(name, FINTS[name]))
	end
	return table.concat({
		"local FFLAGS = {",
		table.concat(flagLines, "\n"),
		"}",
		"local FINTS = {",
		table.concat(intLines, "\n"),
		"}",
		"return {",
		"\tcreateGetFFlag = function(name, defaultValue)",
		"\t\tlocal value = FFLAGS[name]",
		"\t\tlocal resolved = if value ~= nil then value else defaultValue == true",
		"\t\treturn function() return resolved end",
		"\tend,",
		"\tcreateGetFInt = function(name, defaultValue)",
		"\t\tlocal value = FINTS[name]",
		"\t\tlocal resolved = if value ~= nil then value else (defaultValue or 0)",
		"\t\treturn function() return resolved end",
		"\tend,",
		"\tcreateGetFString = function(_name, defaultValue)",
		"\t\tlocal resolved = defaultValue or ''",
		"\t\treturn function() return resolved end",
		"\tend,",
		"}",
		"",
	}, "\n")
end

return table.freeze {
	FFLAGS = FFLAGS,
	FINTS = FINTS,
	safeFlags = safeFlags,
	studioSource = studioSource,
}
