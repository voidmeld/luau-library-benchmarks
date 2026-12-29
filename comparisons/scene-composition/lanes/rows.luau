--!strict
--!optimize 2

local Types = require "./types"

type Node = (string, Types.Properties, { unknown }?) -> unknown

local function unavailable(): never error("A row scope supplies only value, node and event", 0) end

local function rowScope(value: <T>(T) -> Types.Source<T>, node: Node, event: (string) -> unknown): Types.Scope
	return {
		value = value,
		node = node,
		event = event,
		keyed = unavailable,
		branch = unavailable,
		counterState = unavailable,
		spring = unavailable,
	}
end

local function state(scope: Types.Scope, initial: string): Types.RowState
	local selected = scope.value(false)
	return {
		label = scope.value(initial),
		selected = selected,
		highlight = selected.bind(function(current: boolean): unknown return if current then 0 else 1 end),
	}
end

local function node(scope: Types.Scope, row: Types.ModelRow, position: unknown): unknown
	return scope.node("Frame", {
		LayoutOrder = position,
		BackgroundTransparency = row.highlight,
	}, {
		scope.node("TextLabel", { Text = tostring(row.id), LayoutOrder = 1 }),
		scope.node("TextLabel", { Text = row.label.binding, LayoutOrder = 2 }),
		scope.node("TextButton", { Text = "select", LayoutOrder = 3, [scope.event "Activated"] = row.select }),
		scope.node("TextButton", { Text = "remove", LayoutOrder = 4, [scope.event "Activated"] = row.remove }),
	})
end

local function counter(node: Node, source: Types.Source<number>): Types.CounterState
	return {
		node = node("TextLabel", { Text = source.bind(function(n: number): unknown return tostring(n) end) }),
		write = source.write,
	}
end

local function present<K>(rows: { K }): unknown
	local result: { [K]: boolean } = {}
	for _, row in rows do
		result[row] = true
	end
	return result
end

local function byId<K>(rows: { K & Types.Row }): unknown
	local result: { [number]: K } = {}
	for _, row in rows do
		result[row.id] = row
	end
	return result
end

local function positions(rows: { Types.ModelRow }): unknown
	local result: { [number]: number } = {}
	for index, row in rows do
		result[row.id] = index
	end
	return result
end

return {
	node = node,
	state = state,
	scope = rowScope,
	counter = counter,
	present = present,
	byId = byId,
	positions = positions,
}
