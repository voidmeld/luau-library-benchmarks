--!strict
local T = require "./types"
type Instance = T.Instance
type State = T.State
return function(states: { [unknown]: State })
	local renderValue: (value: unknown, depth: number) -> string
	function renderValue(value: unknown, depth: number): string
		if type(value) == "string" then return ("%q"):format(value) end
		if type(value) ~= "table" or depth > 3 then return tostring(value) end
		local dictionary: { [string]: unknown } = {}
		for key, item in value do
			if type(key) == "string" then dictionary[key] = item end
		end
		local datatype = dictionary.__datatype
		if datatype == nil then return tostring(value) end
		local fields: { string } = {}
		for key in dictionary do
			if key ~= "__datatype" then table.insert(fields, key) end
		end
		table.sort(fields)
		local parts: { string } = {}
		for _, key in fields do
			local field = dictionary[key]
			if type(field) ~= "function" then
				table.insert(parts, ("%s=%s"):format(key, renderValue(field, depth + 1)))
			end
		end
		return ("%s(%s)"):format(tostring(datatype), table.concat(parts, ","))
	end

	local function snapshot(object: Instance, keys: { string }?, sortBy: string?): string
		local wanted: { string }
		if keys ~= nil then
			wanted = table.clone(keys)
			table.sort(wanted)
		else
			wanted = {}
		end

		local lines: { string } = {}
		local function walk(current: Instance, depth: number)
			local state = states[current]
			local rendered: { string } = {}
			for _, key in wanted do
				local value = state.properties[key]
				if value ~= nil then table.insert(rendered, ("%s=%s"):format(key, renderValue(value, 0))) end
			end
			table.insert(
				lines,
				("%s%s{%s}"):format(string.rep(" ", depth), state.className, table.concat(rendered, ","))
			)
			local children = state.children
			if sortBy ~= nil then
				children = table.clone(children)
				local sortKey = sortBy
				table.sort(children, function(left: Instance, right: Instance): boolean
					local leftKey = states[left].properties[sortKey]
					local rightKey = states[right].properties[sortKey]
					if leftKey == rightKey then
						return tostring(states[left].properties.Name) < tostring(states[right].properties.Name)
					end
					local sortableLeft = leftKey or 0
					local sortableRight = rightKey or 0
					if type(sortableLeft) == "string" and type(sortableRight) == "string" then
						return sortableLeft < sortableRight
					elseif type(sortableLeft) == "number" and type(sortableRight) == "number" then
						return sortableLeft < sortableRight
					end
					error("benchmark environment: snapshot keys must both be numbers or strings", 0)
				end)
			end
			for _, child in children do
				walk(child, depth + 1)
			end
		end
		walk(object, 0)
		return table.concat(lines, "\n")
	end

	return snapshot
end
