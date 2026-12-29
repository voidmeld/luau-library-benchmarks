--!strict
--!optimize 2
local Types = require "../types"
local Theme = require "./plain-theme"
export type Node = Types.Node
export type StackOptions = { gap: number?, width: number?, height: number?, fill: boolean?, surface: string? }
local Roblox = require "@verify/src/roblox"
return function(
	create: (Types.Engine, string, string, Roblox.Instance?, { [string]: unknown }?) -> Node,
	place: (Node, Roblox.Instance?) -> (),
	padding: (Types.Engine, Node, number, number, number?) -> Node,
	vector2: (Types.Engine, unknown) -> { X: number, Y: number, Magnitude: number },
	ordered: { [Node]: number }
)
	type Hold = {
		constraint: Node,
		widest: number,
		length: number,
		revision: number,
		floor: number,
		pending: boolean,
		updated: boolean,
		face: unknown,
		size: unknown,
		prefix: string,
	}

	local holds: { [Node]: Hold } = {}
	setmetatable(holds, { __mode = "k" })
	local WIDTH_GENERATION = 4096
	local recentWidths: { [string]: number } = {}
	local olderWidths: { [string]: number } = {}
	local recentCount = 0

	local function rememberWidth(key: string, width: number)
		if recentCount >= WIDTH_GENERATION then
			olderWidths, recentWidths, recentCount = recentWidths, {}, 0
		end
		recentWidths[key] = width
		recentCount += 1
	end

	local function recallWidth(key: string): number?
		local width = recentWidths[key]
		if width == nil then
			width = olderWidths[key]
			if width ~= nil then rememberWidth(key, width) end
		end
		return width
	end
	type Requests = { alive: boolean, free: { [string]: { Node } } }
	local requests: { [Types.Engine]: Requests } = {}
	setmetatable(requests, { __mode = "k" })

	local function request(world: Types.Engine, held: Hold, value: string): (Node, () -> ())
		local pool = requests[world]
		if pool == nil then
			local fresh: Requests = { alive = true, free = {} }
			pool = fresh
			requests[world] = fresh
		end
		local active: Requests = pool
		local available = active.free[held.prefix]
		if available == nil then
			local fresh: { Node } = {}
			available = fresh
			active.free[held.prefix] = fresh
		end
		local free: { Node } = available
		local params = table.remove(free)
		if params == nil then
			local made = world.new "GetTextBoundsParams"
			made.Font, made.Size, made.Width = held.face, held.size, 0
			params = made
		end
		local chosen = assert(params)
		chosen.Text = value
		return chosen,
			function()
				if active.alive then
					table.insert(free, chosen)
				else
					chosen:Destroy()
				end
			end
	end

	local function releaseRequests(world: Types.Engine)
		local pool = requests[world]
		if pool then
			pool.alive = false
			for _, free in pool.free do
				for _, params in free do
					params:Destroy()
				end
			end
			requests[world] = nil
		end
	end

	local function widthOf(world: Types.Engine, held: Hold, node: Node, value: string, ready: (number) -> ()): number?
		local service = world.textService
		if service == nil then
			local bounds: unknown = node.TextBounds
			return if world.types.typeof(bounds) == "Vector2" then vector2(world, bounds).X else 0
		end
		local key = held.prefix .. value
		local cached = recallWidth(key)
		if cached ~= nil then return cached end
		local params, recycle = request(world, held, value)
		local function measure()
			local ok, bounds: unknown = pcall(service.GetTextBoundsAsync, service, params)
			recycle()
			if ok and world.types.typeof(bounds) == "Vector2" then
				local width = vector2(world, bounds).X
				rememberWidth(key, width)
				ready(width)
			end
		end
		world.spawn(measure)
		return recentWidths[key]
	end

	local function floorTo(world: Types.Engine, held: Hold, width: number)
		if held.floor ~= width then
			held.floor = width
			held.constraint.MinSize = world.types.Vector2.new(width, 0)
		end
	end

	local function widen(world: Types.Engine, held: Hold, length: number, revision: number, width: number)
		if length ~= held.length or revision ~= held.revision or held.constraint.Parent == nil then return end
		if width > held.widest then held.widest = width end
		if held.updated then floorTo(world, held, held.widest) end
	end

	local function reserve(world: Types.Engine, held: Hold, node: Node, value: string, length: number, revision: number)
		local width = widthOf(world, held, node, value, function(measuredWidth: number)
			held.pending = false
			widen(world, held, length, revision, measuredWidth)
		end)
		if width then
			widen(world, held, length, revision, width)
		else
			held.pending = true
		end
	end

	local function restyle(held: Hold, node: Node)
		held.face, held.size = node:GetStyled "FontFace", node:GetStyled "TextSize"
		held.prefix = `{tostring(held.face)}|{tostring(held.size)}|`
	end

	local function holdFor(world: Types.Engine, node: Node): Hold
		local hold = holds[node]
		if hold == nil then
			local current = tostring(node.Text)
			local length = utf8.len(current) or #current
			local created: Hold = {
				constraint = create(world, "UISizeConstraint", "Hold", node),
				widest = 0,
				length = length,
				revision = 0,
				floor = 0,
				pending = false,
				updated = false,
				face = nil,
				size = nil,
				prefix = "",
			}
			restyle(created, node)
			holds[node] = created
			hold = created
			reserve(world, created, node, current, length, 0)
			local function reset()
				created.revision += 1
				created.widest = 0
				created.updated = false
				restyle(created, node)
				floorTo(world, created, 0)
				local now = tostring(node.Text)
				created.length = utf8.len(now) or #now
				reserve(world, created, node, now, created.length, created.revision)
			end
			for _, property in { "FontFace", "TextSize" } do
				node:GetStyledPropertyChangedSignal(property):Connect(reset)
			end
		end
		return assert(hold)
	end

	local function text(
		world: Types.Engine,
		parent: Node?,
		name: string,
		value: string,
		bound: boolean?,
		kind: string?
	): Node
		local node = create(world, "TextLabel", name, nil, {
			Text = value,
			AutoLocalize = if bound then false else nil,
			Size = world.types.UDim2.fromOffset(0, 0),
			AutomaticSize = world.types.Enum.AutomaticSize.XY,
			TextXAlignment = world.types.Enum.TextXAlignment.Left,
		})
		node:AddTag(Theme.tags.text)
		if kind ~= "" then node:AddTag(assert(Theme.typeTags[kind or "body"], "unknown type role")) end
		place(node, parent)
		if bound then holdFor(world, node) end
		return node
	end

	local function fill(world: Types.Engine, node: Node): Node
		node.Size = world.types.UDim2.fromScale(1, 0)
		node.AutomaticSize = world.types.Enum.AutomaticSize.Y
		return node
	end

	local function cardText(
		world: Types.Engine,
		parent: Node,
		name: string,
		value: string,
		kind: "label" | "caption",
		top: number,
		bottom: number
	): Node
		local node = fill(world, text(world, parent, name, value, nil, kind))
		node.TextWrapped = true
		node.TextTruncate = world.types.Enum.TextTruncate.AtEnd
		padding(world, node, Theme.card.inset, top, bottom)
		local size = if kind == "caption" then Theme.typography.caption else Theme.typography.label
		local clamp = create(world, "UISizeConstraint", "LineClamp", node)
		clamp.MaxSize = world.types.Vector2.new(
			math.huge,
			math.ceil(Theme.card.lines * size * Theme.typography.lineHeight) + top + bottom
		)
		return node
	end

	local activations: { [Node]: () -> () } = {}
	setmetatable(activations, { __mode = "k" })

	local TARGET = 44
	local DRAG_THRESHOLD = 6

	local function addFloor(world: Types.Engine, node: Node)
		create(world, "UISizeConstraint", "TargetFloor", node, { MinSize = world.types.Vector2.new(TARGET, TARGET) })
	end

	local function targetFloor(world: Types.Engine, node: Node)
		if node:FindFirstChild "TargetFloor" == nil then addFloor(world, node) end
	end

	local function button(world: Types.Engine, parent: Node, name: string, label: string, activate: () -> ()): Node
		local node = create(world, "TextButton", name, nil, {
			Text = label,
			AutoButtonColor = false,
			Selectable = true,
			Size = world.types.UDim2.fromOffset(0, TARGET),
			AutomaticSize = world.types.Enum.AutomaticSize.XY,
		})
		node:AddTag(Theme.tags.button)
		local input = world.inputService
		if
			label ~= ""
			and input ~= nil
			and input.PreferredInput ~= nil
			and input.PreferredInput ~= world.types.Enum.PreferredInput.KeyboardAndMouse
		then
			addFloor(world, node)
		end
		place(node, parent)
		activations[node] = activate
		node.Activated:Connect(function(...: unknown) activate() end)
		return node
	end

	local function setText(world: Types.Engine, node: Node, value: string)
		local previous = tostring(node.Text)
		if previous == value then return end
		local held = holdFor(world, node)
		held.updated = true
		node.Text = value
		local length = utf8.len(value) or #value
		if length == held.length then
			if held.pending then return end
		else
			held.widest, held.length = 0, length
			held.revision += 1
			floorTo(world, held, 0)
		end
		reserve(world, held, node, value, length, held.revision)
	end

	local function stack(
		world: Types.Engine,
		parent: Node?,
		name: string,
		horizontal: boolean?,
		options: StackOptions?
	): Node
		local settings: StackOptions = options or {}
		local Enum, UDim2 = world.types.Enum, world.types.UDim2
		local width, height = settings.width, settings.height
		local plate = settings.surface
		local node = create(world, "Frame", name, nil, {
			BackgroundTransparency = if plate then nil else 1,
			BorderSizePixel = if plate then nil else 0,
			Size = if settings.fill then UDim2.new(1, 0, 0, height or 0) else UDim2.fromOffset(width or 0, height or 0),
			AutomaticSize = if settings.fill
				then (if height then nil else Enum.AutomaticSize.Y)
				elseif width and height then nil
				elseif width then Enum.AutomaticSize.Y
				elseif height then Enum.AutomaticSize.X
				else Enum.AutomaticSize.XY,
		})
		create(world, "UIListLayout", "Layout", node, {
			FillDirection = if horizontal then Enum.FillDirection.Horizontal else nil,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = if settings.gap and settings.gap ~= 0 then world.types.UDim.new(0, settings.gap) else nil,
		})
		if plate then node:AddTag(plate) end
		ordered[node] = 0
		place(node, parent)
		return node
	end

	local function grid(world: Types.Engine, parent: Node, name: string, columns: number, gap: number?): Node
		local spacing = gap or 8
		local node = create(world, "Frame", name, nil, {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = world.types.UDim2.fromScale(1, 0),
			AutomaticSize = world.types.Enum.AutomaticSize.Y,
		})
		create(world, "UIGridLayout", "Layout", node, {
			CellSize = world.types.UDim2.new(1 / columns, -math.ceil(spacing * (columns - 1) / columns), 0, TARGET),
			CellPadding = world.types.UDim2.fromOffset(spacing, spacing),
			FillDirectionMaxCells = columns,
			SortOrder = world.types.Enum.SortOrder.LayoutOrder,
		})
		ordered[node] = 0
		place(node, parent)
		return node
	end

	local function progress(world: Types.Engine, parent: Node, name: string, value: number, flex: boolean?): Node
		local root = stack(world, parent, name, false, { fill = true })
		if flex then create(world, "UIFlexItem", "RowFill", root, { FlexMode = world.types.Enum.UIFlexMode.Fill }) end
		local track = create(world, "Frame", "Track", root, { Size = world.types.UDim2.new(1, 0, 0, 6) })
		track:AddTag(Theme.tags.track)
		local clip = create(world, "Frame", "FillClip", track, {
			ClipsDescendants = true,
			BackgroundTransparency = 1,
			Size = world.types.UDim2.fromScale(1, 1),
		})
		local bar = create(world, "Frame", "Fill1", clip, { Size = world.types.UDim2.fromScale(value, 1) })
		bar:AddTag(Theme.tags.fill)
		return bar
	end

	return {
		text = text,
		fill = fill,
		cardText = cardText,
		button = button,
		setText = setText,
		stack = stack,
		grid = grid,
		progress = progress,
		TARGET = TARGET,
		DRAG_THRESHOLD = DRAG_THRESHOLD,
		targetFloor = targetFloor,
		activations = activations,
		releaseRequests = releaseRequests,
	}
end
