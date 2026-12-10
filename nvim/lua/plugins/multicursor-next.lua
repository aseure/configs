return {
	dir = vim.fn.stdpath("config") .. "/local/multicursor-next",
	name = "multicursor-next",
	keys = {
		{
			"<M-d>",
			function()
				require("multicursor-next").select_next_occurrence()
			end,
			desc = "Add a cursor at the next occurrence of the word",
		},
		{
			"<M-S-d>",
			function()
				require("multicursor-next").unselect_last_occurrence()
			end,
			desc = "Remove the cursor at the last added occurrence",
		},
	},
}
