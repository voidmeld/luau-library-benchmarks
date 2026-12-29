--!strict
--!optimize 2

local Lane = require "../lanes/types"
local prefixes = { "crystal1", "crystal2", "crystar1", "crylon12", "creature", "copper12", "bronze12", "silver12" }
local records: { { row: Lane.Row, name: string } } = {}
for index = 1, 500 do
	records[index] =
		{ row = { id = index }, name = prefixes[(index - 1) % #prefixes + 1] .. string.format("%03d", index) }
end

local function filtered(query: string): { Lane.Row }
	local found: { { row: Lane.Row, name: string } } = {}
	for _, record in records do
		if string.find(record.name, query, 1, true) then table.insert(found, record) end
	end
	table.sort(
		found,
		function(left: { row: Lane.Row, name: string }, right: { row: Lane.Row, name: string })
			return left.name < right.name
		end
	)
	local rows: { Lane.Row } = {}
	for index, record in found do
		rows[index] = record.row
	end
	return rows
end

local queries: { string } = {}
for index = 1, 8 do
	queries[index] = string.sub("crystal1", 1, index)
end
queries[9] = ""

local treeRows: { [number]: Lane.Row } = {}
for id = 1, 3000 do
	treeRows[id] = { id = id }
end

local function visibleTree(expanded: { [number]: boolean }): { Lane.Row }
	local rows: { Lane.Row } = {}
	for root = 1, 10 do
		table.insert(rows, treeRows[root])
		if expanded[root] then
			for child = 1, 10 do
				local childId = 100 + (root - 1) * 10 + child
				table.insert(rows, treeRows[childId])
				if expanded[childId] then
					for leaf = 1, 20 do
						table.insert(rows, treeRows[1000 + (childId - 101) * 20 + leaf])
					end
				end
			end
		end
	end
	return rows
end

local function expandedSet(roots: { number }, children: { number }): { [number]: boolean }
	local set: { [number]: boolean } = {}
	for _, root in roots do
		set[root] = true
	end
	for _, child in children do
		set[child] = true
	end
	return set
end

local function childrenOf(root: number): { number }
	local result: { number } = {}
	for child = 1, 10 do
		result[child] = 100 + (root - 1) * 10 + child
	end
	return result
end

local allOpen = table.clone(childrenOf(1))
table.move(childrenOf(2), 1, 10, 11, allOpen)

type Player = { row: Lane.Row, keys: { [string]: number } }
local players: { Player } = {}
local seed = 20261029
local function random(limit: number): number
	seed = (seed * 48271) % 2147483647
	return seed % limit + 1
end
local words = { "amber", "blaze", "cinder", "drift", "ember", "frost", "glint", "haze" }
local names: { { id: number, name: string } } = {}
for index = 1, 1000 do
	local keys = {
		level = random(100),
		score = random(100000),
		team = random(8),
		wins = random(500),
		losses = random(500),
		ping = random(300),
		id = index,
	}
	players[index] = { row = { id = index }, keys = keys }
	names[index] = { id = index, name = words[random(#words)] .. string.format("%04d", random(10000)) }
end
table.sort(
	names,
	function(left: { id: number, name: string }, right: { id: number, name: string })
		return if left.name == right.name then left.id < right.id else left.name < right.name
	end
)
for rank, entry in names do
	players[entry.id].keys.name = rank
end

type TableView = { column: string, descending: boolean, team: number?, minimumLevel: number? }

local function tableRows(view: TableView): { Lane.Row }
	local found: { Player } = {}
	for _, player in players do
		if (view.team == nil or player.keys.team == view.team) and player.keys.level >= (view.minimumLevel or 0) then
			table.insert(found, player)
		end
	end
	local column, descending = view.column, view.descending
	table.sort(found, function(left: Player, right: Player)
		local a, b = left.keys[column], right.keys[column]
		if a == b then return left.keys.id < right.keys.id end
		return if descending then a > b else a < b
	end)
	local rows: { Lane.Row } = {}
	for index, player in found do
		rows[index] = player.row
	end
	return rows
end

export type ListOf<T> = { initial: T, inputs: { T }, expected: { { Lane.Row } }, view: (T) -> { Lane.Row } }
type ListTask = { open: (<T>(ListOf<T>) -> unknown) -> unknown }

local function listTask<T>(initial: T, inputs: { T }, view: (T) -> { Lane.Row }): ListTask
	local expected: { { Lane.Row } } = {}
	for index, input in inputs do
		expected[index] = view(input)
	end
	local typed: ListOf<T> = { initial = initial, inputs = inputs, expected = expected, view = view }
	return {
		open = function(visit: <U>(ListOf<U>) -> unknown): unknown return visit(typed) end,
	}
end

local collapsed: { [number]: boolean } = {}
local tableViews: { TableView } = {
	{ column = "score", descending = true },
	{ column = "level", descending = false },
	{ column = "level", descending = false, team = 3 },
	{ column = "wins", descending = true, team = 3, minimumLevel = 50 },
	{ column = "wins", descending = true, minimumLevel = 50 },
	{ column = "name", descending = false },
}

local listTasks: { [string]: ListTask } = {
	["filter-as-you-type"] = listTask("", queries, filtered),
	["tree-expand-collapse"] = listTask(collapsed, {
		expandedSet({ 1 }, {}),
		expandedSet({ 1 }, { 101 }),
		expandedSet({ 1 }, childrenOf(1)),
		expandedSet({ 1, 2 }, allOpen),
		expandedSet({ 2 }, allOpen),
		expandedSet({ 1, 2 }, allOpen),
		expandedSet({}, {}),
	}, visibleTree),
	["table-sort-filter"] = listTask({ column = "name", descending = false }, tableViews, tableRows),
}

return listTasks
