--!strict
--!optimize 2

local Types = require "./types"
local function readOnly(_: unknown): () error("A derived value is read-only", 0) end

local function read<T>(source: Types.Source<T>): T return source.read() end

return {
	read = read,
	readOnly = readOnly,
	event = function(): unknown error("Game workloads do not use events", 0) end,
	branch = function(): unknown error("Game workloads mount their page roots directly", 0) end,
	counterState = function(): Types.CounterState error("Game workloads use numeric state", 0) end,
	spring = function(): unknown error("Game workloads do not use springs", 0) end,
}
