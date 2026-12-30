--!strict

local Engine = require "@compose/src/roblox/engine"

export type Counters = {
	instancesCreated: number,
	instancesDestroyed: number,
	propertyWrites: number,
	propertyReads: number,
	parentChanges: number,
	connectionsMade: number,
	connectionsBroken: number,
	eventsFired: number,
	tasksDeferred: number,
}

export type Connection = Engine.Connection
export type StoredConnection = Connection & {
	Connected: boolean,
	disconnect: (Connection) -> (),
	__handler: (...unknown) -> (),
	__datatype: string,
}
export type Signal<A... = ...unknown> = Engine.Signal<A...>
export type StoredSignal = Signal & {
	Once: (Signal, (...unknown) -> ()) -> Connection,
	__fire: (unknown, ...unknown) -> (),
	__sever: (unknown) -> (),
	__datatype: string,
}
export type Instance = {
	[string]: unknown,
	ClassName: string,
	Name: string,
	Parent: unknown,
	Destroy: (Engine.Instance) -> (),
	Clone: (Instance) -> Instance,
	GetChildren: (Instance) -> { Instance },
	GetDescendants: (Instance) -> { Instance },
	FindFirstChild: (Instance, string) -> Instance?,
	GetFullName: (Instance) -> string,
	GetTags: (Instance) -> { string },
	AddTag: (Instance, string) -> (),
	RemoveTag: (Instance, string) -> (),
	HasTag: (Instance, string) -> boolean,
	ClearAllChildren: (Instance) -> (),
	IsA: (Instance, string) -> boolean,
	IsDescendantOf: (Instance, unknown) -> boolean,
	GetPropertyChangedSignal: (Engine.Instance, string) -> Signal<()>,
	GetAttribute: (Instance, string) -> unknown,
	SetAttribute: (Engine.Instance, string, unknown) -> (),
}
export type InstanceFactory = { new: (string, Instance?) -> Instance }
export type Vector2Value = { X: number, Y: number, Magnitude: number }
export type Vector3Value = { X: number, Y: number, Z: number, Magnitude: number, Position: nil? }
export type Color3Value = { R: number, G: number, B: number, Time: nil?, __datatype: string?, [number]: ColorKeypoint }
export type UDimValue = { Scale: number, Offset: number }
export type UDim2Value = { X: UDimValue, Y: UDimValue }
export type CFrameValue = {
	Position: Vector3Value,
	p: Vector3Value,
	X: number,
	Y: number,
	Z: number,
	Rotation: { number },
	GetComponents: (Engine.CFrame) -> ...number,
}
export type NumberRangeValue = { Min: number, Max: number }
export type NumberKeypoint = { Time: number, Value: number, Envelope: number }
export type NumberSequenceValue = { Keypoints: { NumberKeypoint } }
export type ColorKeypoint = { Time: number, Value: Color3Value, R: nil?, __datatype: string?, [number]: ColorKeypoint }
export type ColorKeypoints = { [number]: ColorKeypoint, Time: nil?, R: nil? }
export type ColorSequenceValue = { Keypoints: { ColorKeypoint } }
export type RectValue = { Min: Vector2Value, Max: Vector2Value }
export type RayValue = { Origin: Vector3Value, Direction: Vector3Value }
export type PhysicalPropertiesValue = {
	Density: number,
	Friction: number,
	Elasticity: number,
	FrictionWeight: number,
	ElasticityWeight: number,
}
export type Int2Value = { X: number, Y: number }
export type Int3Value = { X: number, Y: number, Z: number }
export type Region3Value = { Min: Vector3Value, Max: Vector3Value }
export type Region3int16Value = { Min: Int3Value, Max: Int3Value }
export type DateTimeValue = { UnixTimestampMillis: number }
export type EnumItem = { Name: string, EnumType: string, Value: number }
export type Vector2Factory = {
	new: (number?, number?) -> Vector2Value,
	zero: Vector2Value,
	one: Vector2Value,
	xAxis: Vector2Value,
	yAxis: Vector2Value,
}
export type Vector3Factory = {
	new: (number?, number?, number?) -> Vector3Value,
	zero: Vector3Value,
	one: Vector3Value,
	xAxis: Vector3Value,
	yAxis: Vector3Value,
	zAxis: Vector3Value,
}
export type RunService = {
	Heartbeat: Signal<number>,
	RenderStepped: Signal<number>,
	PreRender: Signal<number>,
	PostSimulation: Signal<number>,
	IsClient: () -> boolean,
	IsServer: () -> boolean,
	IsRunning: () -> boolean,
	IsStudio: () -> boolean,
	BindToRenderStep: (RunService, string, number, (...unknown) -> ()) -> (),
	UnbindFromRenderStep: (RunService, string) -> (),
}
export type Globals = {
	[string]: unknown,
	Instance: InstanceFactory,
	game: { GetService: (unknown, string) -> unknown, IsLoaded: () -> boolean },
	workspace: unknown,
	Vector2: Vector2Factory,
	Vector3: Vector3Factory,
	Color3: {
		new: (number?, number?, number?) -> Color3Value,
		fromRGB: (number?, number?, number?) -> Color3Value,
		fromHSV: (number, number, number) -> Color3Value,
	},
	UDim: { new: (number?, number?) -> UDimValue },
	UDim2: {
		new: (number?, number?, number?, number?) -> UDim2Value,
		fromScale: (number?, number?) -> UDim2Value,
		fromOffset: (number?, number?) -> UDim2Value,
	},
	CFrame: { new: (number | Vector3Value, number?, number?) -> CFrameValue, identity: CFrameValue },
	NumberRange: { new: (number, number?) -> NumberRangeValue },
	NumberSequenceKeypoint: { new: (number, number, number?) -> NumberKeypoint },
	NumberSequence: { new: (number | { NumberKeypoint }, number?) -> NumberSequenceValue },
	ColorSequenceKeypoint: { new: (number, Color3Value) -> ColorKeypoint },
	ColorSequence: { new: (Color3Value | ColorKeypoint | ColorKeypoints, Color3Value?) -> ColorSequenceValue },
	Rect: { new: (number | Vector2Value, number | Vector2Value?, number?, number?) -> RectValue },
	Ray: { new: (Vector3Value, Vector3Value) -> RayValue },
	PhysicalProperties: { new: (number, number?, number?, number?, number?) -> PhysicalPropertiesValue },
	Region3: { new: (Vector3Value, Vector3Value) -> Region3Value },
	Region3int16: { new: (Int3Value, Int3Value) -> Region3int16Value },
	Vector2int16: { new: (number?, number?) -> Int2Value },
	Vector3int16: { new: (number?, number?, number?) -> Int3Value },
	DateTime: { fromUnixTimestampMillis: (number) -> DateTimeValue, fromUnixTimestamp: (number) -> DateTimeValue },

	Enum: { [string]: { [string]: EnumItem } },
	typeof: (unknown) -> string,
	os: { clock: () -> number, time: () -> number, date: typeof(os.date) },
	task: {
		defer: ((...unknown) -> (), ...unknown) -> (),
		delay: (number, (...unknown) -> (), ...unknown) -> (),
		spawn: <A...>((A...) -> () | thread, A...) -> (),
		cancel: (thread) -> (),
		wait: (number?) -> number,
		synchronize: () -> (),
		desynchronize: () -> (),
	},
}
export type Environment = {
	watchWrites: ((((Instance, string) -> ())?) -> ())?,
	globals: Globals,
	heartbeat: Signal,
	container: () -> Instance,
	step: (number) -> (),
	drain: () -> (),
	counters: () -> Counters,
	resetCounters: () -> (),
	liveInstances: () -> number,
	liveConnections: () -> number,
	snapshot: (Instance, { string }?, string?) -> string,
	fire: (Instance, string, ...unknown) -> (),
	diagnostics: () -> { string },
	get: (Instance, string) -> unknown,
	children: (Instance) -> { Instance },
	instance: (unknown) -> Instance,
	signal: (Instance, string) -> Signal,
	load: <T>(path: string) -> T,
	callback: (value: unknown) -> (...unknown) -> (),
	entries: (value: unknown) -> { [unknown]: unknown },
}
export type State = {
	className: string,
	properties: { [string]: unknown },
	children: { Instance },
	parent: Instance?,
	events: { [string]: StoredSignal },
	changed: { [string]: StoredSignal },
	attributes: { [string]: unknown },
	tags: { [string]: true },
	destroyed: boolean,
}

return {}
