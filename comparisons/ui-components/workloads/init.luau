--!strict
--!optimize 2

local Types = require "./types"

export type Workload = Types.Workload

local all: { Types.Workload } = {}
for _, group in
	{
		require "@self/readouts",
		require "@self/inventory",
		require "@self/scrolling",

		require "@self/settings",
		require "@self/controls",

		require "@self/toast-tabs",
		require "@self/radial",
		require "@self/navigation",

		require "@self/leaderboard",
		require "@self/themed-screen",
		require "@self/transfer",

		require "@self/preferences",
		require "@self/adaptation",
		require "@self/gamepad-grid",
		require "@self/traversal",

		require "@self/modals",
		require "@self/native-motion",
	}
do
	for _, workload in group do
		table.insert(all, workload)
	end
end

return { all = all }
