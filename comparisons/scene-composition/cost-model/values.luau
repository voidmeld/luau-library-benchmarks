--!strict
local T = require "./types"
type Vector2Value = T.Vector2Value
type Vector3Value = T.Vector3Value
type Color3Value = T.Color3Value
type UDimValue = T.UDimValue
type UDim2Value = T.UDim2Value
type CFrameValue = T.CFrameValue
type NumberKeypoint = T.NumberKeypoint
type NumberSequenceValue = T.NumberSequenceValue
type ColorKeypoint = T.ColorKeypoint
type ColorKeypoints = T.ColorKeypoints
type ColorSequenceValue = T.ColorSequenceValue
type RayValue = T.RayValue
type Int3Value = T.Int3Value
type Region3Value = T.Region3Value
type Region3int16Value = T.Region3int16Value
type EnumItem = T.EnumItem
local Engine = require "@compose/src/roblox/engine"
type LookupMeta = { __index: unknown?, __tostring: unknown? }

local function dictionaryMeta<K, V>(object: { [K]: V }, meta: LookupMeta) setmetatable(object, meta) end

return function()
	type Operators = { [string]: unknown }

	local metas: { [string]: { [string]: unknown } } = {}
	local function decorate(name: string, fields: { __datatype: string? }, operators: Operators?)
		fields.__datatype = name
		local cached = metas[name]
		if cached then
			setmetatable(fields, cached)
			return
		end
		local meta: Operators = operators or {}
		meta.__eq = function(left: { [string]: unknown }, right: { [string]: unknown }): boolean
			for key, value in left do
				if key ~= "__datatype" and right[key] ~= value then return false end
			end
			return true
		end
		meta.__tostring = function(): string return name end
		metas[name] = meta
		setmetatable(fields, meta)
	end

	local function tagged<T>(name: string, fields: T & { __datatype: string? }, operators: Operators?): T
		decorate(name, fields, operators)
		return fields
	end

	local Vector2 = {}
	local Vector3 = {}
	local UDim = {}
	local UDim2 = {}

	local function scale2(value: Vector2Value, factor: number): Vector2Value
		return Vector2.new(value.X * factor, value.Y * factor)
	end
	function Vector2.new(x: number?, y: number?): Vector2Value
		local vx, vy = x or 0, y or 0
		return tagged("Vector2", { X = vx, Y = vy, Magnitude = math.sqrt(vx * vx + vy * vy) }, metas.Vector2 or {
			__add = function(a: Vector2Value, b: Vector2Value): Vector2Value return Vector2.new(a.X + b.X, a.Y + b.Y) end,
			__sub = function(a: Vector2Value, b: Vector2Value): Vector2Value return Vector2.new(a.X - b.X, a.Y - b.Y) end,
			__mul = function(a: Vector2Value | number, b: Vector2Value | number): Vector2Value
				if type(b) == "number" then
					assert(type(a) == "table")
					return scale2(a, b)
				end
				if type(a) == "number" then return scale2(b, a) end
				return Vector2.new(a.X * b.X, a.Y * b.Y)
			end,
			__div = function(a: Vector2Value, b: Vector2Value | number): Vector2Value
				if type(b) == "number" then return scale2(a, 1 / b) end
				return Vector2.new(a.X / b.X, a.Y / b.Y)
			end,
			__unm = function(a: Vector2Value): Vector2Value return Vector2.new(-a.X, -a.Y) end,
		})
	end
	Vector2.zero = Vector2.new(0, 0)
	Vector2.one = Vector2.new(1, 1)
	Vector2.xAxis = Vector2.new(1, 0)
	Vector2.yAxis = Vector2.new(0, 1)

	local function scale3(value: Vector3Value, factor: number): Vector3Value
		return Vector3.new(value.X * factor, value.Y * factor, value.Z * factor)
	end
	function Vector3.new(x: number?, y: number?, z: number?): Vector3Value
		local vx, vy, vz = x or 0, y or 0, z or 0
		return tagged("Vector3", {
			X = vx,
			Y = vy,
			Z = vz,
			Position = nil,
			Magnitude = math.sqrt(vx * vx + vy * vy + vz * vz),
		}, metas.Vector3 or {
			__add = function(a: Vector3Value, b: Vector3Value): Vector3Value
				return Vector3.new(a.X + b.X, a.Y + b.Y, a.Z + b.Z)
			end,
			__sub = function(a: Vector3Value, b: Vector3Value): Vector3Value
				return Vector3.new(a.X - b.X, a.Y - b.Y, a.Z - b.Z)
			end,
			__mul = function(a: Vector3Value | number, b: Vector3Value | number): Vector3Value
				if type(b) == "number" then
					assert(type(a) == "table")
					return scale3(a, b)
				end
				if type(a) == "number" then return scale3(b, a) end
				return Vector3.new(a.X * b.X, a.Y * b.Y, a.Z * b.Z)
			end,
			__div = function(a: Vector3Value, b: Vector3Value | number): Vector3Value
				if type(b) == "number" then return scale3(a, 1 / b) end
				return Vector3.new(a.X / b.X, a.Y / b.Y, a.Z / b.Z)
			end,
			__unm = function(a: Vector3Value): Vector3Value return Vector3.new(-a.X, -a.Y, -a.Z) end,
		})
	end
	Vector3.zero = Vector3.new(0, 0, 0)
	Vector3.one = Vector3.new(1, 1, 1)
	Vector3.xAxis = Vector3.new(1, 0, 0)
	Vector3.yAxis = Vector3.new(0, 1, 0)
	Vector3.zAxis = Vector3.new(0, 0, 1)

	local NumberRange = {}
	function NumberRange.new(minimum: number, maximum: number?)
		return tagged("NumberRange", { Min = minimum, Max = if maximum ~= nil then maximum else minimum })
	end

	local NumberSequenceKeypoint = {}
	function NumberSequenceKeypoint.new(time: number, value: number, envelope: number?)
		return tagged("NumberSequenceKeypoint", { Time = time, Value = value, Envelope = envelope or 0 })
	end

	local NumberSequence = {}
	function NumberSequence.new(first: number | { NumberKeypoint }, second: number?): NumberSequenceValue
		local keypoints: { NumberKeypoint }
		if type(first) == "table" then
			keypoints = first
		elseif second ~= nil then
			keypoints = {
				NumberSequenceKeypoint.new(0, first),
				NumberSequenceKeypoint.new(1, second),
			}
		else
			keypoints = { NumberSequenceKeypoint.new(0, first), NumberSequenceKeypoint.new(1, first) }
		end
		return tagged("NumberSequence", { Keypoints = keypoints })
	end

	local ColorSequenceKeypoint = {}
	function ColorSequenceKeypoint.new(time: number, value: Color3Value): ColorKeypoint
		local fields: ColorKeypoint = { Time = time, Value = value, R = nil }
		return tagged("ColorSequenceKeypoint", fields)
	end

	local ColorSequence = {}
	function ColorSequence.new(
		first: Color3Value | ColorKeypoint | ColorKeypoints,
		second: Color3Value?
	): ColorSequenceValue
		local keypoints: { ColorKeypoint }
		if first.Time ~= nil then
			keypoints = { first }
		elseif first.R ~= nil then
			local last = if second ~= nil then second else first
			keypoints = {
				ColorSequenceKeypoint.new(0, first),
				ColorSequenceKeypoint.new(1, last),
			}
		else
			keypoints = first
		end
		return tagged("ColorSequence", { Keypoints = keypoints })
	end

	local Rect = {}
	function Rect.new(
		minX: number | Vector2Value,
		minY: number | Vector2Value?,
		maxX: number?,
		maxY: number?
	): { Min: Vector2Value, Max: Vector2Value }
		if type(minX) == "table" then
			assert(type(minY) == "table")
			return tagged("Rect", { Min = minX, Max = minY })
		end
		assert(type(minY) ~= "table")
		return tagged("Rect", {
			Min = Vector2.new(minX, minY),
			Max = Vector2.new(maxX, maxY),
		})
	end

	local Ray = {}
	function Ray.new(origin: Vector3Value, direction: Vector3Value): RayValue
		return tagged("Ray", { Origin = origin, Direction = direction })
	end

	local PhysicalProperties = {}
	function PhysicalProperties.new(
		density: number,
		friction: number?,
		elasticity: number?,
		frictionWeight: number?,
		elasticityWeight: number?
	)
		return tagged("PhysicalProperties", {
			Density = density,
			Friction = friction or 0,
			Elasticity = elasticity or 0,
			FrictionWeight = frictionWeight or 1,
			ElasticityWeight = elasticityWeight or 1,
		})
	end

	local Region3 = {}
	function Region3.new(minimum: Vector3Value, maximum: Vector3Value): Region3Value
		return tagged("Region3", { CFrame = nil, Size = nil, Min = minimum, Max = maximum })
	end

	local Region3int16 = {}
	function Region3int16.new(minimum: Int3Value, maximum: Int3Value): Region3int16Value
		return tagged("Region3int16", { Min = minimum, Max = maximum })
	end

	local Vector2int16 = {}
	function Vector2int16.new(x: number?, y: number?)
		return tagged("Vector2int16", { X = math.floor(x or 0), Y = math.floor(y or 0) })
	end

	local Vector3int16 = {}
	function Vector3int16.new(x: number?, y: number?, z: number?)
		return tagged("Vector3int16", { X = math.floor(x or 0), Y = math.floor(y or 0), Z = math.floor(z or 0) })
	end

	local DateTime = {}
	function DateTime.fromUnixTimestampMillis(millis: number)
		return tagged("DateTime", { UnixTimestampMillis = millis })
	end
	function DateTime.fromUnixTimestamp(seconds: number) return DateTime.fromUnixTimestampMillis(seconds * 1000) end

	local Color3 = {}
	function Color3.new(r: number?, g: number?, b: number?): Color3Value
		local fields: Color3Value = { R = r or 0, G = g or 0, B = b or 0, Time = nil }
		return tagged("Color3", fields)
	end
	function Color3.fromRGB(r: number?, g: number?, b: number?)
		return Color3.new((r or 0) / 255, (g or 0) / 255, (b or 0) / 255)
	end
	function Color3.fromHSV(h: number, s: number, v: number)
		local c = v * s
		local x = c * (1 - math.abs((h * 6) % 2 - 1))
		local m = v - c
		return Color3.new(c + m, x + m, m)
	end

	function UDim.new(scale: number?, offset: number?): UDimValue
		return tagged("UDim", { Scale = scale or 0, Offset = offset or 0 }, metas.UDim or {
			__add = function(a: UDimValue, b: UDimValue): UDimValue
				return UDim.new(a.Scale + b.Scale, a.Offset + b.Offset)
			end,
			__sub = function(a: UDimValue, b: UDimValue): UDimValue
				return UDim.new(a.Scale - b.Scale, a.Offset - b.Offset)
			end,
			__unm = function(a: UDimValue): UDimValue return UDim.new(-a.Scale, -a.Offset) end,
		})
	end

	function UDim2.new(xs: number?, xo: number?, ys: number?, yo: number?): UDim2Value
		return tagged("UDim2", { X = UDim.new(xs, xo), Y = UDim.new(ys, yo) }, metas.UDim2 or {
			__add = function(a: UDim2Value, b: UDim2Value): UDim2Value
				return UDim2.new(
					a.X.Scale + b.X.Scale,
					a.X.Offset + b.X.Offset,
					a.Y.Scale + b.Y.Scale,
					a.Y.Offset + b.Y.Offset
				)
			end,
			__sub = function(a: UDim2Value, b: UDim2Value): UDim2Value
				return UDim2.new(
					a.X.Scale - b.X.Scale,
					a.X.Offset - b.X.Offset,
					a.Y.Scale - b.Y.Scale,
					a.Y.Offset - b.Y.Offset
				)
			end,
			__unm = function(a: UDim2Value): UDim2Value
				return UDim2.new(-a.X.Scale, -a.X.Offset, -a.Y.Scale, -a.Y.Offset)
			end,
		})
	end
	function UDim2.fromScale(x: number?, y: number?): UDim2Value return UDim2.new(x, 0, y, 0) end
	function UDim2.fromOffset(x: number?, y: number?): UDim2Value return UDim2.new(0, x, 0, y) end

	local CFrame = {}
	local frames: { [unknown]: CFrameValue } = {}
	setmetatable(frames, { __mode = "kv" })
	function CFrame.new(x: number | Vector3Value, y: number?, z: number?): CFrameValue
		local position = if type(x) == "table" then x else Vector3.new(x, y, z)
		local frame: CFrameValue = tagged("CFrame", {
			Position = position,
			p = position,
			X = position.X,
			Y = position.Y,
			Z = position.Z,
			Rotation = { 1, 0, 0, 0, 1, 0, 0, 0, 1 },
			GetComponents = function(self: Engine.CFrame): ...number
				local current = frames[self]
				return current.Position.X, current.Position.Y, current.Position.Z, table.unpack(current.Rotation, 1, 9)
			end,
		}, metas.CFrame or {
			__mul = function(a: CFrameValue, b: CFrameValue | Vector3Value): CFrameValue | Vector3Value
				local other = b.Position
				if other ~= nil then
					return CFrame.new(
						Vector3.new(a.Position.X + other.X, a.Position.Y + other.Y, a.Position.Z + other.Z)
					)
				end
				return Vector3.new(a.Position.X + b.X, a.Position.Y + b.Y, a.Position.Z + b.Z)
			end,
		})
		frames[frame] = frame
		return frame
	end
	CFrame.identity = CFrame.new(0, 0, 0)

	local enumItems: { [string]: { [string]: EnumItem } } = {}
	local function enumFor(enumName: string): { [string]: EnumItem }
		local existing = enumItems[enumName]
		if existing ~= nil then return existing end
		local items: { [string]: EnumItem } = {}
		local enum: { [string]: EnumItem } = {}
		dictionaryMeta(enum, {
			__index = function(_: unknown, itemName: string): EnumItem
				local item = items[itemName]
				if item == nil then
					item = tagged("EnumItem", { Name = itemName, EnumType = enumName, Value = 0 })
					items[itemName] = item
				end
				return item
			end,
			__tostring = function(): string return "Enum." .. enumName end,
		})
		enumItems[enumName] = enum
		return enum
	end

	local Enum: { [string]: { [string]: EnumItem } } = {}
	dictionaryMeta(Enum, {
		__index = function(_: unknown, enumName: string): { [string]: EnumItem } return enumFor(enumName) end,
		__tostring = function(): string return "Enums" end,
	})

	return {
		Vector2 = Vector2,
		Vector3 = Vector3,
		Color3 = Color3,
		UDim = UDim,
		UDim2 = UDim2,
		CFrame = CFrame,
		NumberRange = NumberRange,
		NumberSequence = NumberSequence,
		NumberSequenceKeypoint = NumberSequenceKeypoint,
		ColorSequence = ColorSequence,
		ColorSequenceKeypoint = ColorSequenceKeypoint,
		Rect = Rect,
		Ray = Ray,
		Region3 = Region3,
		Region3int16 = Region3int16,
		Vector2int16 = Vector2int16,
		Vector3int16 = Vector3int16,
		PhysicalProperties = PhysicalProperties,
		DateTime = DateTime,
		Enum = Enum,
	}
end
