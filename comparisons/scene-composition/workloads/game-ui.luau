--!strict
--!optimize 2

local Environment = require "../cost-model"
local Types = require "./types"
local Lane = require "../lanes/types"
local Runs = require "./game-runs"
local listTasks = require "./game-lists"
type Harness = Runs.Harness
type Built = Runs.Built
type ListOf<T> = listTasks.ListOf<T>
local caseFor = require "./game-library"
local ids = {
	"derived-diamond",
	"derived-chain-100",
	"derived-fan-in-1000",
	"filter-as-you-type",
	"theme-propagation",
	"hud-per-frame",
	"teardown-under-load",
	"open-close-retention",
	"tree-expand-collapse",
	"form-validation",
	"table-sort-filter",
}

local appIds = { "tree-expand-collapse", "form-validation", "table-sort-filter" }
local function plainPages(harness: Harness, id: string): Built
	local Instance = harness.environment.globals.Instance
	local owner = Instance.new "Frame"
	owner.LayoutOrder = -1
	owner.Parent = harness.container
	local frame: Environment.Instance? = nil
	local nodes: { Environment.Instance }? = nil
	local function close()
		assert(frame):Destroy()
		frame, nodes = nil, nil
	end
	return Runs.pageCase(harness, id, {
		open = function(host: Environment.Instance, count: number, value: number): () -> ()
			local opened = Instance.new "Frame"
			local made: { Environment.Instance } = {}
			for index = 1, count do
				local label = Instance.new "TextLabel"
				label.Text = ""
				label.LayoutOrder = value
				label.Parent = opened
				made[index] = label
			end
			opened.Parent = host
			frame, nodes = opened, made
			return close
		end,
		pulse = function(value: number)
			local live = nodes
			if live then
				for _, label in live do
					label.LayoutOrder = value
				end
			end
			harness.environment.drain()
		end,
		release = function() owner:Destroy() end,
	})
end

local function plainList<T>(harness: Harness, listed: ListOf<T>): Built
	local Instance = harness.environment.globals.Instance
	local frame = Instance.new "Frame"
	local byId: { [number]: Environment.Instance } = {}
	local orderOf: { [number]: number } = {}
	local wanted: { [number]: boolean } = {}
	local function show(rows: { Lane.Row })
		for index, row in rows do
			local id = row.id
			wanted[id] = true
			local label = byId[id]
			if label == nil then
				local created = Instance.new "TextLabel"
				created.Text = tostring(id)
				created.LayoutOrder = index
				created.Parent = frame
				byId[id] = created
				orderOf[id] = index
			elseif orderOf[id] ~= index then
				label.LayoutOrder = index
				orderOf[id] = index
			end
		end
		for id, label in byId do
			if not wanted[id] then
				label:Destroy()
				byId[id] = nil
				orderOf[id] = nil
			end
		end
		table.clear(wanted)
	end
	show(listed.view(listed.initial))
	frame.Parent = harness.container
	return {
		run = Runs.listRun(harness, listed, function(input: T)
			show(listed.view(input))
			harness.environment.drain()
		end),
		release = function()
			frame:Destroy()
			table.clear(byId)
			table.clear(orderOf)
		end,
	}
end

local function plainForm(harness: Harness): Built
	local Instance = harness.environment.globals.Instance
	local frame = Instance.new "Frame"
	local texts: { string } = table.create(Runs.FORM_FIELDS, "")
	local problems: { string } = {}
	local fieldLabels: { Environment.Instance } = {}
	local problemLabels: { Environment.Instance } = {}
	local count = 0
	for index = 1, Runs.FORM_FIELDS do
		local problem = Runs.fieldProblem(index, "")
		problems[index] = problem
		if problem ~= "" then
			count += 1
		end
		local field = Instance.new "TextLabel"
		field.Text = ""
		field.LayoutOrder = 2 * index - 1
		field.Parent = frame
		local message = Instance.new "TextLabel"
		message.Text = problem
		message.LayoutOrder = 2 * index
		message.Parent = frame
		fieldLabels[index], problemLabels[index] = field, message
	end
	local summary = Instance.new "TextLabel"
	summary.Text = Runs.formSummary(count)
	summary.LayoutOrder = Runs.FORM_SUMMARY
	summary.Parent = frame
	frame.Parent = harness.container
	local function update(index: number, text: string)
		if texts[index] == text then return end
		texts[index] = text
		fieldLabels[index].Text = text
		local previous = problems[index]
		local problem = Runs.fieldProblem(index, text)
		if problem == previous then return end
		problems[index] = problem
		problemLabels[index].Text = problem
		local nextCount = count + (if problem == "" then -1 elseif previous == "" then 1 else 0)
		if nextCount ~= count then
			count = nextCount
			summary.Text = Runs.formSummary(count)
		end
	end
	return {
		run = Runs.formRun(harness, function(index: number, text: string)
			update(index, text)
			harness.environment.drain()
		end),
		release = function()
			frame:Destroy()
			table.clear(fieldLabels)
			table.clear(problemLabels)
		end,
	}
end

local function plainTheme(harness: Harness): Built
	local Instance = harness.environment.globals.Instance
	local frame = Instance.new "Frame"
	local consumers: { Environment.Instance } = {}
	for index = 1, Runs.THEME_CONSUMERS do
		local label = Instance.new "TextLabel"
		label.Text = Runs.FIRST_THEME
		label.Parent = frame
		consumers[index] = label
	end
	frame.Parent = harness.container
	local current = Runs.FIRST_THEME
	return {
		run = Runs.themeRun(harness, function(theme: string)
			if theme ~= current then
				current = theme
				for _, label in consumers do
					label.Text = theme
				end
			end
			harness.environment.drain()
		end),
		release = function()
			frame:Destroy()
			table.clear(consumers)
		end,
	}
end

local function plainHud(harness: Harness): Built
	local Instance = harness.environment.globals.Instance
	local frame = Instance.new "Frame"
	local readouts: { Environment.Instance } = {}
	local shown: { number } = table.create(Runs.HUD_READOUTS, 0)
	for index = 1, Runs.HUD_READOUTS do
		local label = Instance.new "TextLabel"
		label.Text = tostring(0)
		label.LayoutOrder = index
		label.Parent = frame
		readouts[index] = label
	end
	frame.Parent = harness.container
	return {
		run = Runs.hudRun(harness, function(tick: number)
			for index, label in readouts do
				local value = tick * Runs.HUD_READOUTS + index
				if value ~= shown[index] then
					shown[index] = value
					label.Text = tostring(value)
				end
			end
			harness.environment.drain()
		end),
		release = function()
			frame:Destroy()
			table.clear(readouts)
		end,
	}
end

local function plainDerived(harness: Harness, id: string): Built
	local Instance = harness.environment.globals.Instance
	local derive: (number) -> number
	if id == "derived-diamond" then
		derive = function(head: number): number return Runs.joined(head * 2, head + 10) end
	elseif id == "derived-chain-100" then
		local steps: { (number) -> number } = {}
		for index = 1, Runs.CHAIN_LENGTH do
			steps[index] = function(value: number): number return value + 1 end
		end
		derive = function(head: number): number
			local value = head
			for _, step in steps do
				value = step(value)
			end
			return value
		end
	else
		local values: { number } = {}
		for index = 1, Runs.FAN_IN do
			values[index] = index
		end
		derive = function(head: number): number
			values[1] = head
			local total = 0
			for _, value in values do
				total += value
			end
			return total
		end
	end
	local frame = Instance.new "Frame"
	local label = Instance.new "TextLabel"
	label.Text = tostring(derive(1))
	label.Parent = frame
	frame.Parent = harness.container
	return {
		run = Runs.derivedRun(harness, id, function(head: number)
			label.Text = tostring(derive(head))
			harness.environment.drain()
		end),
		release = function() frame:Destroy() end,
	}
end

local function plainCase(id: string): Types.Case
	return Runs.stateCase(function(harness: Harness): Built
		if id == "teardown-under-load" or id == "open-close-retention" then
			return plainPages(harness, id)
		elseif id == "form-validation" then
			return plainForm(harness)
		elseif id == "theme-propagation" then
			return plainTheme(harness)
		elseif id == "hud-per-frame" then
			return plainHud(harness)
		end
		local task = listTasks[id]
		if task then
			local built: Built? = nil
			task.open(function<T>(listed: ListOf<T>): unknown
				built = plainList(harness, listed)
				return nil
			end)
			return assert(built)
		end
		return plainDerived(harness, id)
	end)
end

local all: { Types.Workload } = {}
for _, id in ids do
	table.insert(all, {
		id = id,
		title = id,
		what = (if table.find(appIds, id) then "App UI: " else "Game UI: ") .. id,
		samples = 9,
		iterations = if string.sub(id, 1, 8) == "derived-" or id == "theme-propagation" then 3 else 1,
		warmup = 2,
		cases = { plain = plainCase(id) },
	})
end

local function contains(id: string): boolean return table.find(ids, id) ~= nil end

return { all = all, caseFor = caseFor, contains = contains }
