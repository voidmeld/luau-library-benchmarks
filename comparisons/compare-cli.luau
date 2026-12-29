--!strict

local process = require "@lute/process"
return function(name: string)
	local scene = name == "scene-composition"
	local out = "build/" .. name .. "-comparison"
	local values: { [string]: string } = {}
	local filter: string? = nil
	local verify = false
	local mode: "like-for-like" | "as-shipped" = "like-for-like"
	local gateFlags: { string } = {}
	local merged: { string } = {}
	local index = 2
	while index <= #process.args do
		local option = process.args[index]
		if option == "--verify" then
			verify = true
		elseif scene and option == "--mode" then
			index += 1
			local value = process.args[index]
			if value == "as-shipped" or value == "like-for-like" then
				mode = value
			else
				error("--mode must be as-shipped or like-for-like", 0)
			end
		elseif option == "--shard" or option == "--weights" or option == "--record-weights" then
			index += 1
			table.insert(gateFlags, option)
			local value = assert(process.args[index], "missing value for " .. option)
			values[option] = value
			table.insert(gateFlags, value)
		elseif option == "--merge" then
			while process.args[index + 1] ~= nil and string.sub(process.args[index + 1], 1, 2) ~= "--" do
				index += 1
				table.insert(merged, process.args[index])
			end
			assert(#merged > 0, "--merge needs shard output directories")
		elseif option == "--out" or option == "--filter" then
			index += 1
			local value = assert(process.args[index], "missing value for " .. option)
			if option == "--out" then
				out = value
			else
				filter = value
			end
		else
			error(
				"usage: lute run comparisons/"
					.. name
					.. "/compare.luau [--verify]"
					.. (if scene then " [--mode like-for-like|as-shipped]" else "")
					.. " [--filter text] [--out directory] [--shard index/count] [--weights path] [--record-weights path] [--merge directory...]",
				0
			)
		end
		index += 1
	end
	return out, filter, verify, merged, mode, gateFlags, values
end
