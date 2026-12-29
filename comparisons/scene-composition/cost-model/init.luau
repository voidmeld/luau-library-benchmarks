--!strict
local T = require "./cost-model/types"
export type Counters = T.Counters
export type Connection = T.Connection
export type StoredConnection = T.StoredConnection
export type Signal<A... = ...unknown> = T.Signal<A...>
export type StoredSignal = T.StoredSignal
export type Instance = T.Instance
export type InstanceFactory = T.InstanceFactory
export type Vector2Value = T.Vector2Value
export type Vector3Value = T.Vector3Value
export type Color3Value = T.Color3Value
export type UDimValue = T.UDimValue
export type UDim2Value = T.UDim2Value
export type CFrameValue = T.CFrameValue
export type NumberRangeValue = T.NumberRangeValue
export type NumberKeypoint = T.NumberKeypoint
export type NumberSequenceValue = T.NumberSequenceValue
export type ColorKeypoint = T.ColorKeypoint
export type ColorKeypoints = T.ColorKeypoints
export type ColorSequenceValue = T.ColorSequenceValue
export type RectValue = T.RectValue
export type RayValue = T.RayValue
export type PhysicalPropertiesValue = T.PhysicalPropertiesValue
export type Int2Value = T.Int2Value
export type Int3Value = T.Int3Value
export type Region3Value = T.Region3Value
export type Region3int16Value = T.Region3int16Value
export type DateTimeValue = T.DateTimeValue
export type EnumItem = T.EnumItem
export type Vector2Factory = T.Vector2Factory
export type Vector3Factory = T.Vector3Factory
export type RunService = T.RunService
export type Globals = T.Globals
export type Environment = T.Environment
export type State = T.State
local snapshotFor = require "./cost-model/snapshot"
local values = require "./cost-model/values"
local instancesFor = require "./cost-model/instances"
type LookupMeta = { __index: unknown?, __tostring: unknown? }
local function serviceMeta(object: { GetService: (unknown, string) -> unknown }, meta: LookupMeta)
	setmetatable(object, meta)
end

local function tableFields(value: unknown): { [string]: unknown }
	assert(type(value) == "table")
	return value :: { [string]: unknown }
end

local function zeroCounters(): Counters
	return {
		instancesCreated = 0,
		instancesDestroyed = 0,
		propertyWrites = 0,
		propertyReads = 0,
		parentChanges = 0,
		connectionsMade = 0,
		connectionsBroken = 0,
		eventsFired = 0,
		tasksDeferred = 0,
	}
end

type Handler = (...unknown) -> ()

local function create(): Environment
	local counters = zeroCounters()
	local data = values()
	local model = instancesFor(counters, data.Vector3.zero)
	local newInstance, stateOf, states, instances, roots, makeSignal =
		model.new, model.state, model.states, model.instances, model.roots, model.signal
	local Vector2 = data.Vector2
	type Deferred = { fn: Handler, arguments: { n: number, [number]: unknown } }
	type Delayed = { at: number, fn: Handler, arguments: { n: number, [number]: unknown } }
	local deferred: { Deferred } = {}
	local delayed: { Delayed } = {}
	local clock = 0
	local clockReads = 0

	local function typeName(value: unknown): string
		local kind = typeof(value)
		if kind == "userdata" then
			if states[value] ~= nil then return "Instance" end
			return "userdata"
		end
		if kind ~= "table" then return kind end
		local datatype = rawget(tableFields(value), "__datatype")
		if datatype ~= nil then
			assert(type(datatype) == "string")
			return datatype
		end
		return "table"
	end

	local heartbeat = makeSignal()
	local renderStepped = makeSignal()
	local runService = {
		Heartbeat = heartbeat,
		RenderStepped = renderStepped,
		PostSimulation = heartbeat,
		PreRender = renderStepped,
		IsClient = function(): boolean return true end,
		IsServer = function(): boolean return false end,
		IsRunning = function(): boolean return true end,
		IsStudio = function(): boolean return false end,
	}

	type RenderBinding = { id: string, priority: number, fn: Handler }
	local renderBindings: { RenderBinding } = {}
	function runService.BindToRenderStep(_self: Instance, id: string, priority: number, fn: Handler)
		table.insert(renderBindings, { id = id, priority = priority, fn = fn })
		table.sort(renderBindings, function(left: RenderBinding, right: RenderBinding): boolean
			if left.priority ~= right.priority then return left.priority < right.priority end
			return left.id < right.id
		end)
	end
	function runService.UnbindFromRenderStep(_self: Instance, id: string)
		for index, binding in renderBindings do
			if binding.id == id then
				table.remove(renderBindings, index)
				return
			end
		end
	end

	local guidCounter = 0
	local httpService = {
		GenerateGUID = function(_self: Instance, wrapped: boolean?): string
			guidCounter += 1
			local guid = ("%08x-0000-4000-8000-%012x"):format(guidCounter, guidCounter)
			return if wrapped == false then guid else "{" .. guid .. "}"
		end,
		JSONEncode = function(_self: Instance, value: unknown): string return tostring(value) end,
		JSONDecode = function(_self: Instance, _text: string): unknown return {} end,
	}

	local collectionService = {
		AddTag = function(_self: Instance, instance: Instance, tag: string) stateOf(instance).tags[tag] = true end,
		RemoveTag = function(_self: Instance, instance: Instance, tag: string) stateOf(instance).tags[tag] = nil end,
		HasTag = function(_self: Instance, instance: Instance, tag: string): boolean
			return stateOf(instance).tags[tag] == true
		end,
		GetTags = function(_self: Instance, instance: Instance): { string }
			local tags: { string } = {}
			for tag in stateOf(instance).tags do
				table.insert(tags, tag)
			end
			table.sort(tags)
			return tags
		end,
		GetTagged = function(_self: Instance, _tag: string): { Instance } return {} end,
	}

	local guiService = {
		TopbarInset = nil,
		GetGuiInset = function(): (Vector2Value, Vector2Value) return Vector2.new(0, 36), Vector2.new(0, 0) end,
		GetPropertyChangedSignal = function(_self: Instance, _property: string): Signal
			return {
				Connect = function()
					return { Disconnect = function() end, Connected = true }
				end,
			}
		end,
	}

	local services: { [string]: unknown } = {
		RunService = runService,
		HttpService = httpService,
		CollectionService = collectionService,
		GuiService = guiService,
	}
	local dataModel = {
		IsLoaded = function(): boolean return true end,
		GetService = function(_self: unknown, name: string): unknown
			local existing = services[name]
			if existing == nil then
				existing = newInstance "Folder"
				services[name] = existing
			end
			return existing
		end,
	}
	model.setGame(dataModel)
	serviceMeta(dataModel, {
		__index = function(_: unknown, key: string): unknown return services[key] end,
	})

	local pack = table.pack
	local task = {
		defer = function(fn: Handler, ...: unknown)
			counters.tasksDeferred += 1
			table.insert(deferred, { fn = fn, arguments = pack(...) })
		end,
		delay = function(seconds: number, fn: Handler, ...: unknown)
			counters.tasksDeferred += 1
			table.insert(delayed, { at = clock + seconds, fn = fn, arguments = pack(...) })
		end,
		spawn = function<A...>(fn: ((A...) -> ()) | thread, ...: A...)
			if type(fn) == "thread" then
				coroutine.resume(fn, ...)
			else
				fn(...)
			end
		end,
		cancel = function(_thread: thread) end,
		wait = function(_seconds: number?): number return 0 end,
		synchronize = function() end,
		desynchronize = function() end,
	}

	local function drain()
		local passes = 0
		while true do
			local remaining: { Delayed } = {}
			for _, entry in delayed do
				if entry.at <= clock then
					table.insert(deferred, { fn = entry.fn, arguments = entry.arguments })
				else
					table.insert(remaining, entry)
				end
			end
			delayed = remaining
			if #deferred == 0 then break end
			passes += 1
			if passes > 10000 then error("benchmark environment: deferred work did not settle", 0) end
			local batch = deferred
			deferred = {}
			for _, entry in batch do
				entry.fn(table.unpack(entry.arguments, 1, entry.arguments.n))
			end
		end
	end

	local function step(delta: number)
		clock += delta
		local due: { Delayed } = {}
		local remaining: { Delayed } = {}
		for _, entry in delayed do
			if entry.at <= clock then
				table.insert(due, entry)
			else
				table.insert(remaining, entry)
			end
		end
		delayed = remaining
		table.sort(due, function(left: Delayed, right: Delayed): boolean return left.at < right.at end)
		for _, entry in due do
			entry.fn(table.unpack(entry.arguments, 1, entry.arguments.n))
		end

		for _, binding in table.clone(renderBindings) do
			binding.fn(delta)
		end
		renderStepped:__fire(delta)
		heartbeat:__fire(delta)
		drain()
	end

	local diagnostics: { string } = {}
	local function record(...: unknown)
		local parts: { string } = {}
		for index = 1, select("#", ...) do
			table.insert(parts, tostring((select(index, ...))))
		end
		table.insert(diagnostics, table.concat(parts, "\t"))
	end

	local globals: Globals = {
		assert = assert,
		bit32 = bit32,
		buffer = buffer,
		coroutine = coroutine,
		error = error,
		getmetatable = getmetatable,
		ipairs = ipairs,
		math = math,
		newproxy = newproxy,
		next = next,
		pairs = pairs,
		pcall = pcall,
		print = record,
		warn = record,
		rawequal = rawequal,
		rawget = rawget,
		rawlen = rawlen,
		rawset = rawset,
		select = select,
		setmetatable = setmetatable,
		string = string,
		table = table,
		tonumber = tonumber,
		tostring = tostring,
		type = type,
		unpack = unpack,
		utf8 = utf8,
		vector = vector,
		xpcall = xpcall,
		_G = {},

		os = {
			clock = function(): number
				clockReads += 1
				return clock + clockReads * 1e-9
			end,
			time = function(): number return math.floor(clock) end,
			date = os.date,
		},
		debug = {
			info = debug.info,
			traceback = debug.traceback,
			profilebegin = function(_label: string) end,
			profileend = function() end,
			setmemorycategory = function(_label: string) end,
			resetmemorycategory = function() end,
			getmemorycategory = function(): string return "cost-model" end,
		},

		game = dataModel,
		workspace = dataModel:GetService "Workspace",
		Instance = {
			new = function(className: string, parent: Instance?): Instance
				local object = newInstance(className)
				if parent ~= nil then object.Parent = parent end
				return object
			end,
		},
		typeof = typeName,
		task = task,
		Vector2 = data.Vector2,
		Vector3 = data.Vector3,
		Color3 = data.Color3,
		UDim = data.UDim,
		UDim2 = data.UDim2,
		CFrame = data.CFrame,
		NumberRange = data.NumberRange,
		NumberSequence = data.NumberSequence,
		NumberSequenceKeypoint = data.NumberSequenceKeypoint,
		ColorSequence = data.ColorSequence,
		ColorSequenceKeypoint = data.ColorSequenceKeypoint,
		Rect = data.Rect,
		Ray = data.Ray,
		Region3 = data.Region3,
		Region3int16 = data.Region3int16,
		Vector2int16 = data.Vector2int16,
		Vector3int16 = data.Vector3int16,
		PhysicalProperties = data.PhysicalProperties,
		DateTime = data.DateTime,
		Enum = data.Enum,
	}

	local snapshot = snapshotFor(states)
	return {
		globals = globals,
		watchWrites = model.watch,
		heartbeat = heartbeat,
		container = function(): Instance
			local container = newInstance "Folder"
			roots[container] = true
			return container
		end,
		step = step,
		drain = drain,
		counters = function(): Counters return table.clone(counters) end,
		resetCounters = function()
			counters.instancesCreated = 0
			counters.instancesDestroyed = 0
			counters.propertyWrites = 0
			counters.propertyReads = 0
			counters.parentChanges = 0
			counters.connectionsMade = 0
			counters.connectionsBroken = 0
			counters.eventsFired = 0
			counters.tasksDeferred = 0
		end,
		liveInstances = model.liveInstances,
		liveConnections = model.liveConnections,
		snapshot = snapshot,
		diagnostics = function(): { string } return table.clone(diagnostics) end,
		fire = function(object: Instance, event: string, ...: unknown)
			local signal = stateOf(object).events[event]
			if signal == nil then error(("%s has no event %q"):format(stateOf(object).className, event), 0) end
			signal:__fire(...)
		end,
		get = function(object: Instance, key: string): unknown return stateOf(object).properties[key] end,
		children = function(object: Instance): { Instance } return table.clone(stateOf(object).children) end,
		instance = function(value: unknown): Instance return assert(instances[value]) end,
		signal = function(object: Instance, event: string): Signal return stateOf(object).events[event] end,
		load = function<T>(path: string): T return error("benchmark environment has no library loader for " .. path, 0) end,
		callback = function(_value: unknown): (...unknown) -> ()
			return error("benchmark environment has no callback boundary", 0)
		end,
		entries = function(_value: unknown): { [unknown]: unknown }
			return error("benchmark environment has no entry boundary", 0)
		end,
	}
end

return {
	create = create,
	zeroCounters = zeroCounters,
}
