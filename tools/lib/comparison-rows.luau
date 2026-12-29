--!strict
--!native
local fs = require "@std/fs"

export type Row = { workload: string, lane: string, ratio: number?, cells: { string } }

return function(path: string): { Row }
	local rows: { Row } = {}
	for _, line in string.split(fs.readFileToString(path), "\n") do
		local cells: { string } = {}
		for _, cell in string.split(line, "|") do
			table.insert(cells, (string.gsub(cell, "^%s*(.-)%s*$", "%1")))
		end
		if cells[4] and string.match(cells[3], "^%d+$") then
			table.insert(rows, {
				workload = cells[2],
				lane = (string.gsub(cells[4], " %(workaround%)$", "")),
				ratio = tonumber((string.gsub(cells[7] or "", "x$", ""))),
				cells = cells,
			})
		end
	end
	return rows
end
