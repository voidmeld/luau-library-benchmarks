--!strict
--!optimize 2

local Environment = require "../cost-model"
local Types = require "./types"
local State = require "./state"
local Helpers = require "./helpers"
local Rows = require "./rows"
local Joined = require "./joined"

type Binding<T> = { getValue: (Binding<T>) -> T, map: (Binding<T>, (T) -> unknown) -> unknown }
type RowProps = { row: Types.ModelRow, index: number }
type React = {
	useRef: <T>(T) -> { current: T },
	createElement: (unknown, Types.Properties?, { unknown }?) -> unknown,
	memo: (unknown) -> unknown,
	createBinding: <T>(T) -> (Binding<T>, (T) -> ()),
	joinBindings: (unknown) -> unknown,
	useState: <T>(T) -> (T, (T) -> ()),
	useLayoutEffect: (() -> () -> (), { unknown }) -> (),
	useMemo: <T>(() -> T, { unknown }) -> T,
	createContext: (unknown) -> { Provider: unknown, Consumer: unknown },
	Event: { [string]: unknown },
}
type Root = { render: (Root, unknown) -> (), unmount: (Root) -> () }
type ReactRoblox = {
	createRoot: (Environment.Instance) -> Root,
	flushSync: (() -> ()) -> (),
	unstable_batchedUpdates: (() -> ()) -> (),
}

type Render = { count: number, positions: { [unknown]: number }, values: { [number]: unknown } }
type GameRowProps = { row: Types.Row, index: number }
local function gameDriver(
	environment: Environment.Environment,
	stateDriver: State.State?,
	react: React,
	renderer: ReactRoblox
): Types.Driver
	local Row = react.memo(
		function(props: GameRowProps): unknown
			return react.createElement("TextLabel", { Text = tostring(props.row.id), LayoutOrder = props.index })
		end
	)
	local render: Render = { count = 0, positions = {}, values = {} }
	local function constant<T>(current: T, write: (T) -> ()): Types.Source<T>
		local source: Types.Source<T> = {
			binding = current,
			read = function(): T return current end,
			write = write,
			bind = function(map: (T) -> unknown): unknown return map(current) end,
		}
		render.count += 1
		render.values[render.count] = current
		render.positions[source] = render.count
		return source
	end
	local untracked: { number }? = nil
	local api: Types.Scope = {
		select = function<T, U>(source: Types.Source<T>, map: (T) -> U): Types.Source<U>
			local current = source.read()
			local selected = react.useMemo(function(): U return map(current) end, { current })
			return constant(selected, Helpers.readOnly)
		end,
		value = function<T>(initial: T): Types.Source<T>
			local current, update = react.useState(initial)
			if stateDriver then
				local empty: State.Cell<T>? = nil
				local stored = react.useRef(empty)
				react.useLayoutEffect(function()
					local cell = assert(stateDriver).value(initial, update)
					stored.current = cell
					return function()
						cell.release()
						stored.current = nil
					end
				end, {})
				return constant(current, function(next: T) assert(stored.current).write(next) end)
			end
			return constant(current, update)
		end,
		computed = function<T>(body: (Types.Use) -> T): Types.Source<T>
			local tracked = react.useRef(untracked)
			local known = tracked.current
			local first: { value: T }? = nil
			local positions: { number }
			if known then
				positions = known
			else
				local found: { number } = {}
				first = {
					value = body(function<U>(source: Types.Source<U>): U
						table.insert(
							found,
							(assert(render.positions[source], "A derived value read an unknown source"))
						)
						return source.read()
					end),
				}
				tracked.current = found
				positions = found
			end
			local dependencies: { unknown } = table.create(#positions)
			for index, position in positions do
				dependencies[index] = render.values[position]
			end
			local value = react.useMemo(
				function(): T return if first then first.value else body(Helpers.read) end,
				dependencies
			)
			return constant(value, Helpers.readOnly)
		end,
		node = function(class: string, properties: Types.Properties, children: { unknown }?): unknown
			return react.createElement(class, properties, children)
		end,
		keyed = function(list: Types.Source<{ Types.Row }>): unknown
			local children: { unknown } = {}
			for index, row in list.read() do
				children[index] = react.createElement(Row, { key = tostring(row.id), row = row, index = index })
			end
			return react.createElement("Frame", {}, children)
		end,
		event = Helpers.event,
		branch = Helpers.branch,
		counterState = Helpers.counterState,
		spring = Helpers.spring,
	}
	return {
		mount = function(container, build)
			local root = renderer.createRoot(container)
			local owned: Render = { count = 0, positions = {}, values = {} }
			local function release()
				root:unmount()
				owned.count = 0
				table.clear(owned.positions)
				table.clear(owned.values)
				environment.drain()
			end
			local ok, detail = pcall(function()
				renderer.flushSync(function()
					root:render(react.createElement(function(): unknown
						render = owned
						owned.count = 0
						table.clear(owned.positions)
						return build(api)
					end))
				end)
				environment.drain()
			end)
			if not ok then
				release()
				error(detail, 0)
			end
			return release
		end,
		batch = function(run)
			renderer.flushSync(function()
				renderer.unstable_batchedUpdates(function()
					if stateDriver then
						stateDriver.batch(run)
					else
						run()
					end
				end)
			end)
			environment.drain()
		end,
	}
end

local function create(
	environment: Environment.Environment,
	stateDriver: State.State?,
	dependency: string?,
	game: boolean?
): Types.Driver
	local root = ".lute/dependencies/" .. (dependency or "react") .. "/modules/"
	local loadReact: (string) -> React = environment.load
	local react = loadReact(root .. "react/src")
	local loadRoblox: (string) -> ReactRoblox = environment.load
	local roblox = loadRoblox(root .. "react-roblox/src")
	if game then return gameDriver(environment, stateDriver, react, roblox) end
	local theme = react.createContext(nil)
	local function themed(binding: unknown): unknown return react.createElement("TextLabel", { Text = binding }) end
	local scopeFor: ({ () -> () }) -> Types.Scope
	function scopeFor(releases: { () -> () }): Types.Scope
		local scope: Types.Scope
		local built: Types.Scope = {
			rowState = function(initial: string): Types.RowState return Rows.state(scope, initial) end,
			rows = function(list: Types.Source<{ Types.ModelRow }>): unknown
				local Row = react.memo(
					function(props: RowProps): unknown return Rows.node(scope, props.row, props.index) end
				)
				return react.createElement(function(): unknown
					local rows, update = react.useState(list.read())
					react.useLayoutEffect(function(): () -> () return assert(list.watch)(update) end, {})
					local children: { unknown } = {}
					for index, row in rows do
						children[index] = react.createElement(Row, { key = tostring(row.id), row = row, index = index })
					end
					return children
				end)
			end,
			spring = function(): unknown error("React has no native spring primitive", 0) end,
			value = function<T>(initial: T): Types.Source<T>
				local binding, update = react.createBinding(initial)
				local listeners: { [(T) -> ()]: boolean } = {}
				local function emit(next: T)
					update(next)
					for listener in listeners do
						listener(next)
					end
				end
				local cell = if stateDriver then stateDriver.value(initial, emit) else nil
				if cell then table.insert(releases, cell.release) end
				return {
					binding = binding,
					read = function(): T return if cell then cell.read() else binding:getValue() end,
					write = function(next: T)
						if cell then
							cell.write(next)
						else
							emit(next)
						end
					end,
					bind = function(map: (T) -> unknown): unknown return binding:map(map) end,
					watch = function(listener: (T) -> ()): () -> ()
						listeners[listener] = true
						return function() listeners[listener] = nil end
					end,
				}
			end,
			node = function(class: string, properties: Types.Properties, children: { unknown }?): unknown
				return react.createElement(class, properties, children)
			end,
			keyed = function(list: Types.Source<{ Types.Row }>): unknown
				return react.createElement(function(): unknown
					local rows, update = react.useState(list.read())
					react.useLayoutEffect(function(): () -> () return assert(list.watch)(update) end, {})
					local children: { unknown } = {}
					for index, row in rows do
						children[index] = react.createElement("TextLabel", {
							key = tostring(row.id),
							Text = tostring(row.id),
							LayoutOrder = index,
						})
					end
					return children
				end)
			end,
			branch = function(open: Types.Source<boolean>, build: (Types.Scope) -> unknown): unknown
				local function branch(): unknown
					local owned = react.useMemo(function(): { () -> () } return {} end, {})
					react.useLayoutEffect(function(): () -> ()
						return function()
							for index = #owned, 1, -1 do
								owned[index]()
							end
							table.clear(owned)
						end
					end, {})
					return react.useMemo(function(): unknown return build(scopeFor(owned)) end, {})
				end
				return react.createElement(function(): unknown
					local visible, update = react.useState(open.read())
					react.useLayoutEffect(function(): () -> () return assert(open.watch)(update) end, {})
					return if visible then react.createElement(branch) else nil
				end)
			end,
			event = function(name: string): unknown return react.Event[name] end,
			counterState = function(initial: number): Types.CounterState
				if stateDriver ~= nil then
					local source = scope.value(initial)
					return {
						node = scope.node("TextLabel", {
							Text = source.bind(function(value: number): unknown return tostring(value) end),
						}),
						write = source.write,
					}
				end
				local write: (number) -> () = function() error("text state is not mounted", 0) end
				local node = react.createElement(function(): unknown
					local text, update = react.useState(initial)
					write = update
					return react.createElement("TextLabel", { Text = tostring(text) })
				end)
				return {
					node = node,
					write = function(text: number) write(text) end,
				}
			end,
		}
		built.provideTheme = function(source: Types.Source<string>, render: () -> unknown): unknown
			return react.createElement(theme.Provider, { value = source.binding }, { render() })
		end
		built.themeNode = function(): unknown return react.createElement(theme.Consumer, { children = themed }) end
		Joined.extend(built, react.joinBindings)
		scope = built
		return scope
	end
	return {
		mount = function(container: Environment.Instance, build: (Types.Scope) -> unknown): () -> ()
			local owned: { () -> () } = {}
			local root = roblox.createRoot(container)
			local ok, detail = pcall(function()
				roblox.flushSync(function() root:render(build(scopeFor(owned))) end)
				environment.drain()
			end)
			if not ok then
				root:unmount()
				environment.drain()
				for _, release in owned do
					release()
				end
				table.clear(owned)
				error(detail, 0)
			end
			return function()
				root:unmount()
				environment.drain()
				for _, release in owned do
					release()
				end
				table.clear(owned)
			end
		end,
		batch = function(run: () -> ())
			roblox.flushSync(function()
				roblox.unstable_batchedUpdates(function()
					if stateDriver then
						stateDriver.batch(run)
					else
						run()
					end
				end)
			end)
			environment.drain()
		end,
	}
end

local function upstream(environment: Environment.Environment): Types.Driver
	return create(environment, nil, "react-upstream")
end
return { create = create, upstream = upstream }
