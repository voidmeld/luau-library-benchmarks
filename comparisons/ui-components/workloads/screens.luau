--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Roblox = require "@verify/src/roblox"
type Watch = { Disconnect: (Watch) -> () }
type InputEvents = {
	LastInputTypeChanged: { Connect: (unknown, () -> ()) -> Watch },
	GetPropertyChangedSignal: (unknown, string) -> { Connect: (unknown, () -> ()) -> Watch },
}
type Easing = { GetValue: (Easing, number, unknown, unknown) -> number }
export type Motion = { elapsed: number, seconds: number, progress: number, sample: (number) -> (), finish: () -> () }
export type Motions = {
	start: (number, (number) -> (), () -> ()) -> Motion,
	cancel: (Motion) -> (),
	stop: () -> (),
}
local function fraction(value: unknown): string
	return if type(value) == "number" then string.format("%.3f", value) else tostring(value)
end

local function describe(world: Types.Engine, node: S.Node, unplaced: boolean?): string
	local facts: { string } = {}
	if node:IsA "TextLabel" or node:IsA "TextButton" then
		local value = tostring(node.Text)
		if value ~= "" then
			table.insert(facts, `text={value}`)
			table.insert(facts, `ink={S.rgb(world, node:GetStyled "TextColor3")}`)
			table.insert(facts, `alpha={fraction(node:GetStyled "TextTransparency")}`)
			table.insert(facts, `size={fraction(node:GetStyled "TextSize")}`)
		end
	end
	local transparency = node:GetStyled "BackgroundTransparency"
	table.insert(facts, `bgAlpha={fraction(transparency)}`)
	if type(transparency) == "number" and transparency < 1 then
		table.insert(facts, `bg={S.rgb(world, node:GetStyled "BackgroundColor3")}`)
	end
	if world.layout and not unplaced then
		local at, size = S.vector2(world, node.AbsolutePosition), S.vector2(world, node.AbsoluteSize)
		table.insert(facts, `at={S.rounded(at.X, 0)},{S.rounded(at.Y, 0)}`)
		table.insert(facts, `extent={S.rounded(size.X, 0)}x{S.rounded(size.Y, 0)}`)
	end
	return table.concat(facts, " ")
end

local function plateOf(world: Types.Engine, name: string): S.Node?
	local at: S.Node? = S.find(world, name)
	while at ~= nil and at ~= world.target do
		local node = at
		if node:IsA "GuiObject" then
			local transparency = node:GetStyled "BackgroundTransparency"
			if type(transparency) == "number" and transparency < 1 then return node end
		end
		local parent = node.Parent
		at = if parent then world.node(parent) else nil
	end
	return nil
end

local function visibleWithin(world: Types.Engine, name: string): string
	local root = S.find(world, name)
	type Entry = { x: number, y: number, line: string }
	local entries: { Entry } = {}
	for _, descendant in root:GetDescendants() do
		local node = world.node(descendant)
		if node:IsA "GuiObject" and node.Visible == true then
			local textual = (node:IsA "TextLabel" or node:IsA "TextButton") and tostring(node.Text) ~= ""
			local transparency = node:GetStyled "BackgroundTransparency"
			if textual or (type(transparency) == "number" and transparency < 1) then
				local at = S.vector2(world, node.AbsolutePosition)
				table.insert(entries, { x = at.X, y = at.Y, line = describe(world, node) })
			end
		end
	end
	table.sort(entries, function(left: Entry, right: Entry): boolean
		if left.x ~= right.x then return left.x < right.x end
		if left.y ~= right.y then return left.y < right.y end
		return left.line < right.line
	end)
	local lines: { string } = {}
	for _, entry in entries do
		table.insert(lines, `{name} > {entry.line}`)
	end
	return table.concat(lines, "\n")
end

local function canvas(world: Types.Engine, name: string): string
	local node = S.find(world, name)
	local position = S.vector2(world, node.CanvasPosition)
	local extent = if world.layout then S.vector2(world, node.AbsoluteCanvasSize) else nil
	return `{name}: canvasAt={S.rounded(position.X, 0)},{S.rounded(position.Y, 0)} canvas={if extent
		then `{S.rounded(extent.X, 0)}x{S.rounded(extent.Y, 0)}`
		else "unmeasured"}`
end

local function press(world: Types.Engine, name: string, label: string)
	for _, descendant in S.find(world, name):GetDescendants() do
		local node = world.node(descendant)
		local text = if node:IsA "TextButton" then tostring(node.Text) else ""
		if text == label or string.sub(text, 1, #label + 1) == label .. " " then
			world.fire(node, "Activated", S.returnKey(world))
			return
		end
	end
	error(`no button labelled {label} in {name}`, 0)
end

local function motions(world: Types.Engine, ease: string): Motions
	local style, towards = S.easing(world, ease)
	local active: { [Motion]: boolean } = {}
	local ticker: Roblox.Connection? = nil
	local service: S.Node? = nil
	local owned = false
	local function eased(share: number): number
		local current = service
		if current == nil then
			local created: S.Node = world.tweenService or world.new "TweenService"
			owned = world.tweenService == nil
			service = created
			current = created
		end
		return ((current :: unknown) :: Easing):GetValue(share, style, towards)
	end
	local function idle()
		local running = ticker
		if next(active) == nil and running then
			ticker = nil
			running:Disconnect()
		end
	end
	local function tick(step: number)
		for motion in table.clone(active) do
			if active[motion] then
				motion.elapsed = math.min(motion.seconds, motion.elapsed + step)
				motion.progress = eased(motion.elapsed / motion.seconds)
				motion.sample(motion.progress)
				if motion.elapsed >= motion.seconds then
					active[motion] = nil
					motion.finish()
				end
			end
		end
		idle()
	end
	return {
		start = function(seconds: number, sample: (number) -> (), finish: () -> ()): Motion
			local motion: Motion = { elapsed = 0, seconds = seconds, progress = 0, sample = sample, finish = finish }
			active[motion] = true
			if ticker == nil then ticker = world.heartbeat:Connect(tick) end
			return motion
		end,
		cancel = function(motion: Motion)
			active[motion] = nil
			idle()
		end,
		stop = function()
			table.clear(active)
			idle()
			local current = service
			if current and owned then current:Destroy() end
			service = nil
		end,
	}
end
type DragSignal = { Connect: (DragSignal, (unknown) -> ()) -> Watch }
export type Detector = { DragStart: DragSignal, DragContinue: DragSignal, DragEnd: DragSignal }
local function keyed(value: unknown): Types.Node return value :: Types.Node end
local function last(input: S.Node): unknown return (input.GetLastInputType :: (S.Node) -> unknown)(input) end
local function key(value: unknown): unknown return (value :: { KeyCode: unknown }).KeyCode end
local function kind(value: unknown): unknown return (value :: { UserInputType: unknown }).UserInputType end
local function detector(value: unknown): Detector return value :: Detector end
local function events(value: unknown): InputEvents return value :: InputEvents end
return {
	describe = describe,
	plateOf = plateOf,
	visibleWithin = visibleWithin,
	canvas = canvas,
	press = press,
	motions = motions,
	keyed = keyed,
	last = last,
	key = key,
	kind = kind,
	detector = detector,
	events = events,
}
