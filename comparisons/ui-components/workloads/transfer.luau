--!strict
--!optimize 2
local Types = require "../types"
local S = require "./support"
local Theme = require "./plain-theme"
local Roblox = require "@verify/src/roblox"
local workloads: { Types.Workload } = {}
local Screens = require "./screens"
local transfer = require "./plain-transfer"
type Watch = { Disconnect: (Watch) -> () }
local function textState(world: Types.Engine, name: string): string?
	local node = S.find(world, name)
	local alpha = node:GetStyled "TextTransparency"
	if alpha == 0 then return nil end
	local state = if type(alpha) == "number" and alpha >= 1
		then "hidden"
		elseif S.simulated(world) or type(alpha) ~= "number" then "fading"
		else string.format("alpha=%.2f", alpha)
	local facts = { `{name}: text={tostring(node.Text)} {state}` }
	if world.layout then
		local at, size = S.vector2(world, node.AbsolutePosition), S.vector2(world, node.AbsoluteSize)
		table.insert(
			facts,
			`at={S.rounded(at.X, 0)},{S.rounded(at.Y, 0)} extent={S.rounded(size.X, 0)}x{S.rounded(size.Y, 0)}`
		)
	end
	return table.concat(facts, " ")
end

table.insert(workloads, {
	id = "tile-transfer-10",
	iterations = 21,
	what = "Pick up 10 tiles with keyboard activation and drop each into the second grid. Before each pickup the player waits for the previous drop preview to shrink away. Checkpoints alternate between the held state and the moment after the drop; the last one waits for the final preview.",
	prepare = function(world: Types.World, lane: Types.Lane): Types.Scene
		local ids: { number } = {}
		local initial: { [number]: string } = {}
		for i = 1, 10 do
			table.insert(ids, i)
			initial[i] = "GridA"
		end
		local placement = S.model(world, lane, initial)
		local destinations: { [number]: string } = table.clone(initial)
		local watchers: { Watch } = {}
		local escape: Roblox.Connection? = nil
		local travels = Screens.motions(world, Theme.motion.travelEase)
		local completed = 0
		local phase = "mounted"
		local stop = S.mount(world, lane, function()
			local UI, Compose = world.UI, world.Compose
			local where = assert(placement)
			local function tiles(grid: string): unknown
				local spec: Types.KeyedCollectionSpec<number, number> = {
					from = function(use: Types.Use): { number }
						local current = use(where)
						local result: { number } = {}
						for _, id in ids do
							if current[id] == grid then table.insert(result, id) end
						end
						return result
					end,
					key = function(id: number) return id end,
					render = function(current: Types.ReadOnlyValue<number>)
						local id = current:peek()
						local tile = UI.Button("Tile" .. id) { label = `Tile {id}` }
						UI.draggable(tile, {
							payload = id,
							onEnd = function(accepted: boolean)
								local now = where:peek()
								if accepted and now[id] ~= destinations[id] then
									local moved = table.clone(now)
									moved[id] = destinations[id]
									where:set(moved)
								end
							end,
						})
						return tile
					end,
				}
				return Compose.keyed(spec)
			end
			local drop = UI.Button "Drop" { label = "Move here" }
			UI.dropTarget(drop, {
				onDrop = function(payload: unknown)
					assert(type(payload) == "number")
					destinations[payload] = "GridB"
				end,
			})
			return UI.VStack "Transfer" {
				width = "fill",
				gap = 8,
				UI.Grid "GridA" { columns = 5, gap = 8, tiles "GridA" },
				UI.Grid "GridB" { columns = 5, gap = 8, tiles "GridB" },
				drop,
			}
		end, function(screen, sheet) escape = transfer(world, screen, sheet, travels, ids, destinations, watchers) end)
		local keyboard = S.returnKey(world)
		return {
			step = function(index: number)
				local travel = S.motion(world, lane).travel
				if index > 20 then
					phase = "settled"
					S.settle(world, travel)
					return
				end
				local tile = math.ceil(index / 2)
				if index % 2 == 1 then
					phase = "held"
					S.settle(world, travel)
					S.fire(world, "Tile" .. tile, "Activated", keyboard)
				else
					phase = "dropped"
					S.fire(world, "Drop", "Activated", keyboard)
					completed = tile
				end
				world.frame()
			end,
			snapshot = function()
				local rows: { string } = {}
				local holding = if phase == "held" then completed + 1 else nil
				local hidden = 0
				for i = 1, #ids do
					local tile = S.find(world, "Tile" .. i)
					local home = tostring(assert(tile.Parent).Name)
					if home ~= (if i <= completed then "GridB" else "GridA") then
						error(
							`tile input did not complete the transfer: Tile{i} is in {home} after {completed} drops`,
							0
						)
					end
					table.insert(rows, tostring(tile.Text) .. ":" .. home)
				end
				local names: { string } = { "Transfer", "GridA", "GridB", "Drop" }
				local lines: { string } = {}
				for i = 1, #ids do
					local state = textState(world, "Tile" .. i)
					if state then
						hidden += 1
						table.insert(lines, state)
					else
						table.insert(names, "Tile" .. i)
					end
				end
				local ghosts = 0
				for _, node in world.target:GetDescendants() do
					if node.Name == "DragGhost" then
						ghosts += 1
					end
				end
				local ghost = world.target:FindFirstChild("DragGhost", true)
				if ghost then
					local scale = ghost:FindFirstChildWhichIsA "UIScale"
					local value: unknown = if scale then world.node(scale):GetStyled "Scale" else 1
					if type(value) == "number" and value > 0 and value < 1 then
						local shrink = if S.simulated(world) then "shrinking" else string.format("scale=%.2f", value)
						table.insert(lines, `DragGhost: {shrink} text={tostring(world.node(ghost).Text)}`)
					else
						table.insert(names, "DragGhost")
					end
				end
				local status = world.target:FindFirstChild("DragStatus", true)
				if status and status:IsA "GuiObject" and status.Visible == true then
					table.insert(names, "DragStatus")
					table.insert(names, "DragStatusText")
				else
					table.insert(lines, "DragStatus: hidden")
				end
				local focused = S.selected(world)
				local focus = if focused then tostring(focused.Name) else "none"
				table.insert(
					rows,
					1,
					`phase={phase} holding={holding or "none"} held={hidden} ghosts={ghosts} sinks={S.sinks(world)} focus={focus}`
				)
				table.insert(rows, table.concat(lines, "\n"))
				table.insert(rows, S.observe(world, names))
				return table.concat(rows, "\n")
			end,
			stop = function()
				for _, watch in watchers do
					watch:Disconnect()
				end
				local listening = escape
				if listening then listening:Disconnect() end
				travels.stop()
				stop()
			end,
		}
	end,
})

return workloads
