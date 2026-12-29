--!strict
local T = require "./types"
type Counters = T.Counters
type Connection = T.Connection
type StoredConnection = T.StoredConnection
type Signal<A... = ...unknown> = T.Signal<A...>
type StoredSignal = T.StoredSignal
type Instance = T.Instance
type State = T.State
local function gui(name: string, properties: { [string]: unknown }): { [string]: unknown }
	properties.Name = name
	properties.Visible = true
	properties.BackgroundTransparency = 0
	properties.BorderSizePixel = 0
	properties.LayoutOrder = 0
	properties.ZIndex = 1
	return properties
end
local CLASS_PROPERTIES: { [string]: { [string]: unknown } } = {
	Folder = { Name = "Folder" },
	Frame = gui("Frame", { Active = false, ClipsDescendants = false }),
	TextLabel = gui("TextLabel", { Text = "", TextTransparency = 0, RichText = false }),
	TextButton = gui("TextButton", { Text = "", AutoButtonColor = true }),
	ImageLabel = gui("ImageLabel", { Image = "" }),
	ScreenGui = { Name = "ScreenGui", Enabled = true, ResetOnSpawn = true, DisplayOrder = 0 },
	BillboardGui = {
		Name = "BillboardGui",
		Enabled = true,
		AlwaysOnTop = false,
		LightInfluence = 0,
		MaxDistance = math.huge,
		ResetOnSpawn = true,
	},
	UIListLayout = { Name = "UIListLayout", Padding = 0 },
	Part = { Name = "Part", Transparency = 0, Anchored = false, CanCollide = true, Position = 0 },
	MeshPart = { Name = "MeshPart", Transparency = 0, Anchored = false, CanCollide = true, Position = 0 },
	Attachment = { Name = "Attachment", Visible = false, Position = 0 },
	Highlight = { Name = "Highlight", Enabled = true, FillTransparency = 0, OutlineTransparency = 0 },
	ParticleEmitter = { Name = "ParticleEmitter", Enabled = false, Rate = 0, Lifetime = 1 },
	Model = { Name = "Model", Transparency = 0 },
	Configuration = { Name = "Configuration" },
}

local CHILD_EVENTS = { "ChildAdded", "ChildRemoved" }
local CLASS_EVENTS: { [string]: { string } } = {
	Frame = { "InputBegan", "InputEnded", "MouseEnter", "MouseLeave", "ChildAdded", "ChildRemoved" },
	TextLabel = { "InputBegan", "ChildAdded", "ChildRemoved" },
	TextButton = { "Activated", "MouseButton1Click", "InputBegan", "ChildAdded", "ChildRemoved" },
	ImageLabel = { "InputBegan", "ChildAdded", "ChildRemoved" },
	UIListLayout = {},
	Part = { "Touched", "TouchEnded", "ChildAdded", "ChildRemoved" },
	MeshPart = { "Touched", "TouchEnded", "ChildAdded", "ChildRemoved" },
}

type Handler = (...unknown) -> ()

return function(counters: Counters, vector3Default: unknown)
	local writeObserver: ((Instance, string) -> ())? = nil
	local liveInstanceCount = 0
	local liveConnectionCount = 0
	local function makeSignal(): StoredSignal
		local handlers: { Handler } = {}
		local connections: { StoredConnection } = {}
		local signal = { __datatype = "RBXScriptSignal" }

		local function release(connection: StoredConnection)
			if not connection.Connected then return end
			connection.Connected = false
			counters.connectionsBroken += 1
			liveConnectionCount -= 1
			for index, candidate in handlers do
				if candidate == connection.__handler then
					table.remove(handlers, index)
					break
				end
			end
			for index, candidate in connections do
				if candidate == connection then
					table.remove(connections, index)
					break
				end
			end
		end

		function signal.Connect(_self: Signal, handler: Handler): Connection
			table.insert(handlers, handler)
			counters.connectionsMade += 1
			liveConnectionCount += 1
			local connection: StoredConnection
			local function disconnect(_self: Connection) release(connection) end
			connection = {
				Connected = true,
				__handler = handler,
				__datatype = "RBXScriptConnection",
				Disconnect = disconnect,
				disconnect = disconnect,
			}
			table.insert(connections, connection)
			return connection
		end

		signal.Once = signal.Connect

		function signal.__fire(_self: unknown, ...: unknown)
			counters.eventsFired += 1
			for _, handler in table.clone(handlers) do
				handler(...)
			end
		end

		function signal.__sever(_self: unknown)
			for _, connection in table.clone(connections) do
				release(connection)
			end
		end

		return signal
	end

	local states: { [unknown]: State } = {}
	local roots: { [unknown]: boolean } = {}
	local gameIdentity: unknown = nil
	setmetatable(states, { __mode = "k" })
	local instances: { [unknown]: Instance } = {}
	setmetatable(instances, { __mode = "kv" })
	local instanceIndex: (object: Instance, key: string) -> unknown
	local instanceNewIndex: (object: Instance, key: string, value: unknown) -> ()

	local function stateOf(object: Instance): State return states[object] end

	local function newInstance(className: string): Instance
		local defaults = CLASS_PROPERTIES[className]
		if defaults == nil then error(("Unable to create an Instance of type %q"):format(className), 0) end
		counters.instancesCreated += 1
		liveInstanceCount += 1

		local events: { [string]: StoredSignal } = {}
		for _, event in CLASS_EVENTS[className] or CHILD_EVENTS do
			events[event] = makeSignal()
		end

		events.Destroying = makeSignal()
		events.AncestryChanged = makeSignal()

		local proxy = newproxy(true)
		local object: Instance = proxy
		instances[object] = object
		local properties = table.clone(defaults)
		if properties.Position ~= nil then properties.Position = vector3Default end
		states[object] = {
			className = className,
			properties = properties,
			children = {},
			parent = nil,
			events = events,
			changed = {},
			attributes = {},
			tags = {},
			destroyed = false,
		}

		local objectMeta = getmetatable(proxy)
		objectMeta.__index = instanceIndex
		objectMeta.__newindex = instanceNewIndex
		objectMeta.__tostring = function(self: Instance): string
			local name = states[self].properties.Name
			assert(type(name) == "string")
			return name
		end
		return object
	end

	local function detach(object: Instance)
		local state = stateOf(object)
		local parent = state.parent
		if parent == nil then return end
		local siblings = stateOf(parent).children
		local index = table.find(siblings, object)
		if index ~= nil then table.remove(siblings, index) end
		state.parent = nil
	end

	local destroyInstance: (object: Instance) -> ()
	local function ancestryChanged(object: Instance)
		stateOf(object).events.AncestryChanged:__fire(object, stateOf(object).parent)
		for _, child in stateOf(object).children do
			ancestryChanged(child)
		end
	end
	function destroyInstance(object: Instance)
		local state = stateOf(object)
		if state.destroyed then return end
		state.destroyed = true
		counters.instancesDestroyed += 1
		liveInstanceCount -= 1

		local destroying = state.events.Destroying
		if destroying ~= nil then destroying:__fire(object) end
		local hadParent = state.parent ~= nil
		detach(object)
		if hadParent then ancestryChanged(object) end
		for _, child in table.clone(state.children) do
			destroyInstance(child)
		end
		state.children = {}
		for _, signal in state.events do
			signal:__sever()
		end
		for _, signal in state.changed do
			signal:__sever()
		end
	end

	local INSTANCE_METHODS: { [string]: unknown } = {}
	INSTANCE_METHODS.IsDescendantOf = function(self: Instance, ancestor: unknown): boolean
		local current = stateOf(self).parent
		while current do
			if current == ancestor or (roots[current] and ancestor == gameIdentity) then return true end
			current = stateOf(current).parent
		end
		return false
	end
	INSTANCE_METHODS.Destroy = destroyInstance
	INSTANCE_METHODS.Clone = function(self: Instance): Instance
		local copy = newInstance(stateOf(self).className)
		for property, value in stateOf(self).properties do
			stateOf(copy).properties[property] = value
		end
		return copy
	end
	INSTANCE_METHODS.GetChildren = function(self: Instance): { Instance } return table.clone(stateOf(self).children) end
	INSTANCE_METHODS.GetDescendants = function(self: Instance): { Instance }
		local found: { Instance } = {}
		local function walk(current: Instance)
			for _, child in stateOf(current).children do
				table.insert(found, child)
				walk(child)
			end
		end
		walk(self)
		return found
	end
	INSTANCE_METHODS.FindFirstChild = function(self: Instance, name: string): unknown?
		for _, child in stateOf(self).children do
			if stateOf(child).properties.Name == name then return child end
		end
		return nil
	end
	INSTANCE_METHODS.GetFullName = function(self: Instance): string
		local parts: { string } = {}
		local current: Instance? = self
		while current ~= nil do
			table.insert(parts, 1, tostring(stateOf(current).properties.Name))
			current = stateOf(current).parent
		end
		return table.concat(parts, ".")
	end
	INSTANCE_METHODS.GetTags = function(self: Instance): { string }
		local tags: { string } = {}
		for tag in stateOf(self).tags do
			table.insert(tags, tag)
		end
		table.sort(tags)
		return tags
	end
	INSTANCE_METHODS.AddTag = function(self: Instance, tag: string) stateOf(self).tags[tag] = true end
	INSTANCE_METHODS.RemoveTag = function(self: Instance, tag: string) stateOf(self).tags[tag] = nil end
	INSTANCE_METHODS.HasTag = function(self: Instance, tag: string): boolean return stateOf(self).tags[tag] == true end
	INSTANCE_METHODS.ClearAllChildren = function(self: Instance)
		for _, child in table.clone(stateOf(self).children) do
			destroyInstance(child)
		end
	end
	INSTANCE_METHODS.IsA = function(self: Instance, className: string): boolean
		return stateOf(self).className == className
	end
	INSTANCE_METHODS.GetPropertyChangedSignal = function(self: Instance, property: string): Signal
		local own = stateOf(self)
		local existing = own.changed[property]
		if existing == nil then
			existing = makeSignal()
			own.changed[property] = existing
		end
		return existing
	end
	INSTANCE_METHODS.GetAttribute = function(self: Instance, name: string): unknown
		return stateOf(self).attributes[name]
	end
	INSTANCE_METHODS.SetAttribute = function(self: Instance, name: string, value: unknown)
		stateOf(self).attributes[name] = value
	end
	function instanceIndex(object: Instance, key: string): unknown
		local state = stateOf(object)
		if key == "ClassName" then
			return state.className
		elseif key == "Parent" then
			return state.parent
		end
		local method = INSTANCE_METHODS[key]
		if method ~= nil then return method end
		local event = state.events[key]
		if event ~= nil then return event end
		counters.propertyReads += 1
		return state.properties[key]
	end

	function instanceNewIndex(object: Instance, key: string, value: unknown)
		local state = stateOf(object)

		if key == "Parent" then
			if state.destroyed then
				if value == nil then return end
				error("The Parent property of a destroyed Instance is locked", 0)
			end
			counters.parentChanges += 1
			if state.parent == instances[value] then return end
			detach(object)
			state.parent = instances[value]
			if value ~= nil then table.insert(stateOf(instances[value]).children, object) end
			ancestryChanged(object)
			return
		end
		if state.events[key] ~= nil then
			error(("%s.%s is an event and cannot be assigned"):format(state.className, key), 0)
		end
		if writeObserver then writeObserver(object, key) end
		if state.destroyed then
			counters.propertyWrites += 1
			state.properties[key] = value
			return
		end
		counters.propertyWrites += 1
		local previous = state.properties[key]
		state.properties[key] = value
		if previous ~= value then
			local signal = state.changed[key]
			if signal ~= nil then signal:__fire() end
		end
	end

	return {
		new = newInstance,
		state = stateOf,
		states = states,
		instances = instances,
		roots = roots,
		signal = makeSignal,
		setGame = function(value: unknown) gameIdentity = value end,
		watch = function(observer: ((Instance, string) -> ())?) writeObserver = observer end,
		liveInstances = function() return liveInstanceCount end,
		liveConnections = function() return liveConnectionCount end,
	}
end
