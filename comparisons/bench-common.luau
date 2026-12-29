--!strict

local fs = require "@std/fs"
local process = require "@lute/process"
local function git(arguments: { string }, optional: boolean?): string
	local result = process.run { "git", table.unpack(arguments) }
	if optional and not result.ok then return "unknown" end
	assert(result.ok, result.stderr)
	return (result.stdout:gsub("%s+$", ""))
end
local function publish(out: string, markdown: string)
	fs.writeStringToFile(out .. "/comparison.md", markdown)
	local summary = process.env.GITHUB_STEP_SUMMARY
	if summary then
		local previous = if fs.exists(summary) then fs.readFileToString(summary) else ""
		fs.writeStringToFile(summary, previous .. markdown)
	end
end
return { git = git, publish = publish }
