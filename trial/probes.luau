--!strict
--!optimize 2

local Types = require "../types"
local S = require "./support"

local LONG = "The north gate opens at dawn, and the whole company has to be through it before the bell rings twice"
local TEXTS = 20
local workloads: { any } = {}

local function shell(world: any, build: () -> any): () -> ()
	return S.mount(world, "facet", build, function() end)
end
local function lines(world: any, more: ((number) -> any)?): any
	local children: { any } = {}
	for index = 1, TEXTS do
		local spec: any = if more then more(index) else { text = LONG }
		spec.lines = 2
		table.insert(children, world.UI.Text("Line" .. index)(spec))
	end
	return world.UI.VStack "Lines" { width = 320, gap = 4, table.unpack(children) }
end

table.insert(workloads, {
	id = "trial-text-lines-mount",
	iterations = 20,
	prepare = function(world: any): any
		local open = world.Compose.cell(false)
		local stop = shell(world, function()
			return world.UI.VStack "Shell" { world.Compose.show(open, function() return lines(world) end) }
		end)
		return {
			step = function()
				open:set(true)
				world.frame()
				open:set(false)
				world.frame()
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "trial-text-lines-write",
	iterations = 40,
	prepare = function(world: any): any
		local text = world.Compose.cell(LONG)
		local stop = shell(world, function()
			return lines(world, function() return { text = text } end)
		end)
		return {
			step = function(index: number)
				text:set(LONG .. index)
				world.frame()
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "trial-text-lines-resize",
	iterations = 40,
	prepare = function(world: any): any
		local size = world.Compose.cell(14)
		local stop = shell(world, function()
			return lines(world, function() return { text = LONG, TextSize = size } end)
		end)
		return {
			step = function(index: number)
				size:set(if index % 2 == 1 then 22 else 14)
				world.frame()
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "trial-press-pop",
	iterations = 10,
	nativeSelection = true,
	prepare = function(world: any): any
		local stop = shell(world, function()
			local children: { any } = {}
			for index = 1, 4 do
				table.insert(children, world.UI.Button("Pop" .. index) { label = `Pop {index}`, pop = true, onActivate = function() end })
			end
			return world.UI.VStack "Pops" { gap = 8, table.unpack(children) }
		end)
		local dressed = 0
		return {
			step = function(index: number)
				local button = S.find(world, "Pop" .. (index - 1) % 4 + 1)
				world.guiService.SelectedObject = button
				world.frame()
				button.Activated:Fire()
				for _ = 1, 40 do
					world.frame()
					if button:FindFirstChild "FeedbackMask" then
						dressed += 1
					end
				end
				assert(dressed > 0, "the press never started its feedback")
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "trial-slider-arrows",
	iterations = 20,
	nativeSelection = true,
	prepare = function(world: any): any
		local value = world.Compose.cell(0)
		local stop = shell(world, function()
			return world.UI.VStack "Panel" {
				gap = 8,
				width = 320,
				world.UI.Button "Above" { label = "Above", onActivate = function() end },
				world.UI.Slider "Level" { value = value, min = 0, max = 100, step = 1 },
			}
		end)
		local expected = 0
		return {
			step = function()
				world.guiService.SelectedObject = S.find(world, "Level")
				world.frame()
				world.key(world.types.Enum.KeyCode.DPadRight)
				world.key(world.types.Enum.KeyCode.DPadRight)
				expected += 2
				assert(value:peek() == expected, `the slider reads {value:peek()} instead of {expected}`)
				world.guiService.SelectedObject = S.find(world, "Above")
				world.frame()
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "trial-slider-range",
	iterations = 40,
	prepare = function(world: any): any
		local value = world.Compose.cell { lower = 0, upper = 100 }
		local stop = shell(world, function()
			return world.UI.VStack "Panel" {
				width = 320,
				world.UI.Slider "Range" { value = value, range = true, min = 0, max = 100, step = 1, label = "Range" },
			}
		end)
		return {
			step = function(index: number)
				value:set { lower = index % 40, upper = 100 - index % 45 }
				world.frame()
			end,
			stop = stop,
		}
	end,
})

table.insert(workloads, {
	id = "trial-pager",
	iterations = 24,
	nativeSelection = true,
	prepare = function(world: any): any
		local selection = world.Compose.cell "page1"
		local stop = shell(world, function()
			local pages: { any } = {}
			for index = 1, 6 do
				table.insert(pages, {
					id = "page" .. index,
					label = "Page " .. index,
					content = function()
						return world.UI.Text("Body" .. index) { text = LONG }
					end,
				})
			end
			return world.UI.PageView "Pager" { selection = selection, pages = pages, Size = world.types.UDim2.fromOffset(320, 200) }
		end)
		return {
			step = function(index: number)
				selection:set("page" .. index % 6 + 1)
				for _ = 1, 6 do
					world.frame()
				end
			end,
			stop = stop,
		}
	end,
})

return workloads :: { Types.Workload }
