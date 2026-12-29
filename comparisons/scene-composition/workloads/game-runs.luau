--!strict
--!optimize 2

local Environment = require "../cost-model"
local Types = require "./types"
local Lists = require "./game-lists"
type ListOf<T> = Lists.ListOf<T>
local HUD_FRAMES = 60
local HUD_READOUTS = 20
local RETENTION_CYCLES = 10
local FORM_FIELDS = 20
local FORM_SUMMARY = 2 * FORM_FIELDS + 1
local THEME_CONSUMERS = 1000
local FIRST_THEME = "light"
local CHAIN_LENGTH = 100
local FAN_IN = 1000

local function fieldProblem(index: number, text: string): string
	if text == "" then return "required" end
	local kind = index % 3
	if kind == 1 then
		return if tonumber(text) == nil then "number" else ""
	elseif kind == 2 then
		return if #text == 6 then "" else "6 characters"
	end
	return ""
end

local formEdits: { { field: number, text: string } } = {}
for index = 1, FORM_FIELDS do
	local kind = index % 3
	table.insert(formEdits, {
		field = index,
		text = if kind == 1
			then tostring(index * 7)
			elseif kind == 2 then string.format("C%05d", index)
			else "Player" .. tostring(index),
	})
end
for index = 5, FORM_FIELDS, 5 do
	table.insert(
		formEdits,
		{ field = index, text = if index % 3 == 1 then "x" .. tostring(index) elseif index % 3 == 2 then "C1" else "" }
	)
end
for index = 1, FORM_FIELDS do
	table.insert(formEdits, { field = index, text = "" })
end

local function formSummary(problems: number): string
	return if problems == 0 then "ready" else tostring(problems) .. " to fix"
end

local joins = 0
local function joined(left: number, right: number): number
	joins += 1
	assert(left / 2 + 10 == right, "The diamond joined inconsistent source versions")
	return left + right
end

local function layoutOrder(environment: Environment.Environment, label: Environment.Instance): number
	local order = environment.get(label, "LayoutOrder")
	assert(type(order) == "number", "LayoutOrder must be a number")
	return order
end

local function labels(environment: Environment.Environment, container: Environment.Instance): { Environment.Instance }
	local result: { Environment.Instance } = {}
	local function visit(node: Environment.Instance)
		for _, child in environment.children(node) do
			if child.ClassName == "TextLabel" then table.insert(result, child) end
			visit(child)
		end
	end
	visit(container)
	return result
end

export type Harness = {
	environment: Environment.Environment,
	container: Environment.Instance,
	checking: boolean,
	observe: () -> (),
	collect: (() -> ())?,
	tick: number,
}

export type Built = { run: () -> (), release: () -> () }

export type Pages = {
	open: (Environment.Instance, number, number) -> () -> (),
	pulse: (number) -> (),
	release: () -> (),
}

local function stateCase(open: (Harness) -> Built): Types.Case
	return Types.stateful(function(context: Types.Context): Types.State
		local environment = context.env
		local keys = { "Text", "LayoutOrder" }
		local function snapshot(): string return environment.snapshot(context.container, keys, "LayoutOrder") end
		local built = open {
			environment = environment,
			container = context.container,
			checking = context.observe ~= nil,
			observe = function()
				local observe = context.observe
				if observe then observe(snapshot()) end
			end,
			collect = context.collect,
			tick = 0,
		}
		environment.drain()
		return { run = built.run, snapshot = snapshot, release = built.release }
	end)
end

local function derivedRun(harness: Harness, id: string, set: (number) -> ()): () -> ()
	local environment = harness.environment
	return function()
		harness.tick += 1
		local tick = harness.tick
		local before = joins
		local writes = if harness.checking then environment.counters().propertyWrites else 0
		set(tick + 1)
		if harness.checking then
			local current = labels(environment, harness.container)
			local expected = if id == "derived-diamond"
				then 3 * (tick + 1) + 10
				elseif id == "derived-chain-100" then tick + 101
				else 500500 + tick
			assert(
				#current == 1 and environment.get(current[1], "Text") == tostring(expected),
				"The derived output is wrong"
			)
			assert(
				environment.counters().propertyWrites - writes == 1,
				"The derived update must commit one property write"
			)
			assert(id ~= "derived-diamond" or joins - before == 1, "The diamond join must recompute once")
		end
		harness.observe()
	end
end

local function listRun<T>(harness: Harness, listed: ListOf<T>, set: (T) -> ()): () -> ()
	local environment = harness.environment
	return function()
		local previous: { [string]: Environment.Instance } = {}
		local positions: { [string]: unknown } = {}
		if harness.checking then
			for _, label in labels(environment, harness.container) do
				local key = tostring(environment.get(label, "Text"))
				previous[key] = label
				positions[key] = environment.get(label, "LayoutOrder")
			end
		end
		for index, input in listed.inputs do
			local before = if harness.checking then environment.counters() else nil
			set(input)
			if before then
				local current = labels(environment, harness.container)
				table.sort(
					current,
					function(left, right) return layoutOrder(environment, left) < layoutOrder(environment, right) end
				)
				local expectedRows = listed.expected[index]
				assert(#current == #expectedRows, "The filtered list has the wrong length")
				local retained: { [string]: Environment.Instance } = {}
				local nextPositions: { [string]: unknown } = {}
				local added, removed, requiredWrites = 0, 0, 0
				for position, label in current do
					local key = tostring(environment.get(label, "Text"))
					assert(
						key == tostring(expectedRows[position].id),
						"The filtered list has the wrong order or values"
					)
					assert(
						environment.get(label, "LayoutOrder") == position,
						"The filtered list has the wrong position"
					)
					assert(previous[key] == nil or previous[key] == label, "A filtered row lost its Instance identity")
					retained[key] = label
					nextPositions[key] = position
					if previous[key] == nil then
						added += 1
						requiredWrites += 2
					elseif positions[key] ~= position then
						requiredWrites += 1
					end
				end
				for key in previous do
					if retained[key] == nil then
						removed += 1
					end
				end
				local after = environment.counters()
				assert(
					after.instancesCreated - before.instancesCreated == added,
					"The search created unnecessary nodes"
				)
				assert(
					after.instancesDestroyed - before.instancesDestroyed == removed,
					"The search did not release removed nodes"
				)
				assert(
					after.propertyWrites - before.propertyWrites >= requiredWrites,
					"The search did not perform the required text and position writes"
				)
				previous = retained
				positions = nextPositions
			end
			harness.observe()
		end
	end
end

local function formRun(harness: Harness, set: (number, string) -> ()): () -> ()
	local environment = harness.environment
	local values: { string } = table.create(FORM_FIELDS, "")
	return function()
		for _, edit in formEdits do
			local previousProblem, previousCount = "", 0
			local before: Environment.Counters? = nil
			if harness.checking then
				previousProblem = fieldProblem(edit.field, values[edit.field])
				for index, text in values do
					if fieldProblem(index, text) ~= "" then
						previousCount += 1
					end
				end
				before = environment.counters()
			end
			set(edit.field, edit.text)
			if before then
				local changed = values[edit.field] ~= edit.text
				values[edit.field] = edit.text
				local count = 0
				for index, text in values do
					if fieldProblem(index, text) ~= "" then
						count += 1
					end
				end
				local current = labels(environment, harness.container)
				assert(#current == FORM_SUMMARY, "The form must keep every field and summary label")
				for _, label in current do
					local order = layoutOrder(environment, label)
					local field = (order + 1) // 2
					local expected = if order == FORM_SUMMARY
						then formSummary(count)
						elseif order % 2 == 1 then values[field]
						else fieldProblem(field, values[field])
					assert(environment.get(label, "Text") == expected, "A form label is stale")
				end
				local required = (if changed then 1 else 0)
					+ (if fieldProblem(edit.field, edit.text) ~= previousProblem then 1 else 0)
					+ (if count ~= previousCount then 1 else 0)
				local after = environment.counters()
				assert(
					after.instancesCreated == before.instancesCreated
						and after.instancesDestroyed == before.instancesDestroyed,
					"A form edit must not create or destroy nodes"
				)
				assert(
					after.propertyWrites - before.propertyWrites >= required,
					"A form edit did not perform the required text writes"
				)
			end
			harness.observe()
		end
	end
end

local function themeRun(harness: Harness, set: (string) -> ()): () -> ()
	local environment = harness.environment
	return function()
		harness.tick += 1
		local nextTheme = if harness.tick % 2 == 1 then "dark" else FIRST_THEME
		local writes = if harness.checking then environment.counters().propertyWrites else 0
		set(nextTheme)
		if harness.checking then
			local current = labels(environment, harness.container)
			assert(#current == THEME_CONSUMERS, "The theme must reach 1,000 nodes")
			for _, label in current do
				assert(environment.get(label, "Text") == nextTheme, "A theme consumer is stale")
			end
			assert(
				environment.counters().propertyWrites - writes == THEME_CONSUMERS,
				"The theme swap must write each consumer once"
			)
		end
		harness.observe()
	end
end

local function hudRun(harness: Harness, set: (number) -> ()): () -> ()
	local environment = harness.environment
	return function()
		for _ = 1, HUD_FRAMES do
			harness.tick += 1
			local tick = harness.tick
			local writes = if harness.checking then environment.counters().propertyWrites else 0
			set(tick)
			environment.step(1 / 60)
			if harness.checking then
				local current = labels(environment, harness.container)
				assert(#current == HUD_READOUTS, "The HUD must keep 20 readouts")
				for _, label in current do
					local index = layoutOrder(environment, label)
					assert(
						environment.get(label, "Text") == tostring(tick * HUD_READOUTS + index),
						"A HUD readout is stale"
					)
				end
				assert(
					environment.counters().propertyWrites - writes == HUD_READOUTS,
					"Each HUD frame must write 20 readouts"
				)
			end
			harness.observe()
		end
	end
end

local function pageCase(harness: Harness, id: string, pages: Pages): Built
	local environment = harness.environment
	local checking = harness.checking
	environment.drain()
	local pageHost = environment.globals.Instance.new "Frame"
	pageHost.Parent = harness.container
	pageHost.LayoutOrder = 1
	local baselineInstances = environment.liveInstances()
	local baselineConnections = environment.liveConnections()
	local count = if id == "open-close-retention" then 500 else 2000
	local tick = 0
	local pulsing = false
	local pulse = environment.heartbeat:Connect(function()
		if pulsing then return end
		pulsing = true
		tick += 1
		pages.pulse(tick)
		pulsing = false
	end)
	return {
		run = function()
			local released: { [number]: Environment.Instance } = {}
			setmetatable(released, { __mode = "v" })
			local releasedCount = 0
			for _ = 1, if id == "open-close-retention" then RETENTION_CYCLES else 1 do
				local close = pages.open(pageHost, count, tick)
				environment.drain()
				for _ = 1, 3 do
					local writes = if checking then environment.counters().propertyWrites else 0
					environment.step(1 / 60)
					if checking then
						local current = labels(environment, harness.container)
						assert(#current == count, "The live page has the wrong node count")
						assert(
							environment.counters().propertyWrites - writes == count,
							"A source pulse must write each live node once"
						)
						for _, label in current do
							assert(environment.get(label, "LayoutOrder") == tick, "A live page missed a source pulse")
						end
					end
				end
				harness.observe()
				if checking then
					for _, label in pageHost:GetDescendants() do
						releasedCount += 1
						released[releasedCount] = label
					end
				end
				close()
				environment.drain()
				local writes = if checking then environment.counters().propertyWrites else 0
				for _ = 1, 3 do
					environment.step(1 / 60)
				end
				if checking then
					assert(environment.counters().propertyWrites == writes, "A released page received a property write")
					assert(environment.liveInstances() == baselineInstances, "A closed page retained nodes")
					assert(
						environment.liveConnections() == baselineConnections + 1,
						"A closed page retained connections"
					)
				end
				harness.observe()
			end
			if checking then
				assert(harness.collect, "Retention parity needs a collection callback")()
				assert(next(released) == nil, "A closed page retained a released node in Luau memory")
			end
		end,
		release = function()
			pulse:Disconnect()
			pages.release()
			pageHost:Destroy()
		end,
	}
end

return {
	CHAIN_LENGTH = CHAIN_LENGTH,
	FAN_IN = FAN_IN,
	FIRST_THEME = FIRST_THEME,
	FORM_FIELDS = FORM_FIELDS,
	FORM_SUMMARY = FORM_SUMMARY,
	HUD_READOUTS = HUD_READOUTS,
	THEME_CONSUMERS = THEME_CONSUMERS,
	derivedRun = derivedRun,
	fieldProblem = fieldProblem,
	formRun = formRun,
	formSummary = formSummary,
	hudRun = hudRun,
	joined = joined,
	listRun = listRun,
	pageCase = pageCase,
	stateCase = stateCase,
	themeRun = themeRun,
}
