--!strict

local function median(samples: { number }): number
	local sorted = table.clone(samples)
	table.sort(sorted)
	local middle = (#sorted + 1) // 2
	return if #sorted % 2 == 1 then sorted[middle] else (sorted[middle] + sorted[middle + 1]) / 2
end

local function memoryColumns(luau: { [string]: number }, id: string, plainId: string): string
	local heap, teardown = luau[id .. "/memory/mounted"], luau[id .. "/memory/teardown"]
	local plain = luau[plainId .. "/memory/mounted"]
	if heap == nil or teardown == nil then return "— | — | —" end
	local heapRatio = if plain == nil then "—" else ("%.2fx"):format(math.max(heap, 1) / math.max(plain, 1))
	return ("%.0f | %s | %.0f"):format(heap, heapRatio, teardown)
end

return { median = median, memoryColumns = memoryColumns }
