--!strict
--!optimize 2

local Environment = require "../cost-model"
local Types = require "./types"
local Derived = require "./derived"
local Rows = require "./rows"

type Destroyable = { Destroy: (Destroyable) -> () }
type State<T> = { Value: T, Destroy: (State<T>) -> () }
type Maid = { GiveTask: (Maid, unknown) -> (), Destroy: (Maid) -> () }
type Observable = { Subscribe: (Observable) -> Destroyable }
type Blend = {
	State: <T>(T) -> State<T>,
	New: (string) -> (Types.Properties) -> Observable,
	Computed: <T>(unknown, (T) -> unknown) -> unknown,
	Throttled: (unknown) -> unknown,
	Shared: (unknown) -> unknown,
	toPropertyObservable: (unknown) -> unknown,
	ComputedPairs: <T>(unknown, (number, T, Maid) -> unknown) -> unknown,
	Spring: (unknown, number, number) -> unknown,
	Children: unknown,
	OnEvent: (string) -> unknown,
	mount: (Environment.Instance, Types.Properties) -> Maid,
}

type GameBlend = {
	Computed: (...unknown) -> unknown,
	Throttled: (unknown) -> unknown,
	Shared: (unknown) -> unknown,
}

local function pack(...: unknown): { unknown } return { ... } end

local function extend(environment: Environment.Environment)
	local loadBlend: (string) -> GameBlend = environment.load
	local blend = loadBlend ".lute/dependencies/blend/src/blend/src/Shared/Blend/Blend.lua"
	local function map(binding: unknown, transform: (unknown) -> unknown): unknown
		return blend.Computed(binding, transform)
	end
	return function(scope: Types.Scope)
		local readers: { [unknown]: () -> unknown } = {}
		local function peek(binding: unknown): unknown
			local reader = readers[binding]
			if reader then return reader() end
			return Derived.value(binding)
		end
		Derived.extend(scope, function(body)
			local dependencies: { unknown } = {}
			local indices: { [unknown]: number } = {}
			body(function(binding)
				if indices[binding] == nil then
					table.insert(dependencies, binding)
					indices[binding] = #dependencies
				end
				return peek(binding)
			end)
			local binding: unknown
			if #dependencies == 1 then
				binding = blend.Shared(blend.Computed(dependencies[1], function(value: unknown): unknown
					return body(function(): unknown return value end)
				end))
			else
				table.insert(dependencies, pack)
				local combined = blend.Computed(table.unpack(dependencies))
				binding = blend.Shared(blend.Computed(blend.Throttled(combined), function(latest: { unknown }): unknown
					return body(function(dependency) return latest[assert(indices[dependency])] end)
				end))
			end
			readers[binding] = function(): unknown return body(peek) end
			return binding
		end, peek, map)
	end
end

local function create(environment: Environment.Environment): Types.Driver
	local loadBlend: (string) -> Blend = environment.load
	local blend = loadBlend ".lute/dependencies/blend/src/blend/src/Shared/Blend/Blend.lua"
	local loadMaidClass: (string) -> { new: () -> Maid } = environment.load
	local maidClass = loadMaidClass ".lute/dependencies/blend/src/maid/src/Shared/Maid.lua"
	local loadRx: (string) -> { distinct: () -> (unknown) -> unknown } = environment.load
	local rx = loadRx ".lute/dependencies/blend/src/rx/src/Shared/Rx.lua"
	local extendGame = extend(environment)
	local function scopeFor(maid: Maid): Types.Scope
		local scope: Types.Scope
		local built: Types.Scope = {
			rowState = function(initial: string): Types.RowState return Rows.state(scope, initial) end,
			spring = function(target: Types.Source<number>, offset: number): unknown
				local moved = blend.Spring(
					target.bind(function(value: number): unknown return value + offset end),
					2 * math.pi / 0.3,
					1
				)
				return blend.Computed(moved, function(value: number): unknown return math.round(value) end)
			end,
			counterState = function(initial: number): Types.CounterState
				local text = scope.value(initial)
				local observed = blend.Throttled(blend.toPropertyObservable(text.binding))
				local formatted = blend.Computed(
					observed,
					function(current: number): unknown return tostring(current) end
				)
				return { node = scope.node("TextLabel", { Text = formatted }), write = text.write }
			end,
			value = function<T>(initial: T): Types.Source<T>
				local state = blend.State(initial)
				maid:GiveTask(state)
				return {
					binding = state,
					read = function(): T return state.Value end,
					write = function(next: T) state.Value = next end,
					bind = function(map: (T) -> unknown): unknown return blend.Computed(state, map) end,
				}
			end,
			node = function(class: string, properties: Types.Properties, children: { unknown }?): unknown
				local props = table.clone(properties)
				if children then props[blend.Children] = children end
				return blend.New(class)(props)
			end,
			keyed = function(list: Types.Source<{ Types.Row }>): unknown
				local positions = blend.Shared(list.bind(function(rows: { Types.Row }): unknown
					local result: { [Types.Row]: number } = {}
					for index, row in rows do
						result[row] = index
					end
					return result
				end))
				local keyed = list.bind(function(rows: { Types.Row }): unknown
					local result: { [number]: Types.Row } = {}
					for _, row in rows do
						result[row.id] = row
					end
					return result
				end)
				return blend.ComputedPairs(keyed, function(_key: number, row: Types.Row): unknown
					return blend.New "TextLabel" {
						Text = tostring(row.id),
						LayoutOrder = rx.distinct()(
							blend.Computed(
								positions,
								function(order: { [Types.Row]: number }): unknown return order[row] or 0 end
							)
						),
					}
				end)
			end,
			rows = function(list: Types.Source<{ Types.ModelRow }>): unknown
				local positions = blend.Shared(list.bind(function(rows: { Types.ModelRow }): unknown
					local result: { [number]: number } = {}
					for index, row in rows do
						result[row.id] = index
					end
					return result
				end))
				local keyed = list.bind(function(rows: { Types.ModelRow }): unknown
					local result: { [number]: Types.ModelRow } = {}
					for _, row in rows do
						result[row.id] = row
					end
					return result
				end)
				return blend.ComputedPairs(keyed, function(_key: number, row: Types.ModelRow): unknown
					local previous = 0
					local position = blend.Computed(positions, function(order: { [number]: number }): unknown
						previous = order[row.id] or previous
						return previous
					end)
					return Rows.node(scope, row, rx.distinct()(position))
				end)
			end,
			branch = function(open: Types.Source<boolean>, build: (Types.Scope) -> unknown): unknown
				local entries = open.bind(
					function(visible: boolean): unknown return if visible then { true } else {} end
				)
				return blend.ComputedPairs(
					entries,
					function(_index: number, _visible: boolean, innerMaid: Maid): unknown
						return build(scopeFor(innerMaid))
					end
				)
			end,
			event = blend.OnEvent,
		}
		scope = built
		extendGame(scope)
		return scope
	end
	return {
		mount = function(container: Environment.Instance, build: (Types.Scope) -> unknown): () -> ()
			local maid = maidClass.new()
			local ok, detail = pcall(
				function() maid:GiveTask(blend.mount(container, { [blend.Children] = build(scopeFor(maid)) })) end
			)
			if not ok then
				maid:Destroy()
				error(detail, 0)
			end
			return function() maid:Destroy() end
		end,
		batch = function(run: () -> ())
			run()
			environment.drain()
		end,
	}
end

return { create = create }
