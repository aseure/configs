local function statusline_filename()
	local name = vim.fn.expand("%:~:.")
	return (name == "" and "[No Name]" or name:gsub("%%", "%%%%")) .. "%m%r"
end

local function statusline_active()
	local statusline = require("mini.statusline")
	local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
	return statusline.combine_groups({
		{ hl = mode_hl, strings = { mode } },
		{ hl = "MiniStatuslineDevinfo", strings = { vim.b.gitsigns_head } },
		"%<",
		{ hl = "MiniStatuslineFilename", strings = { statusline_filename() } },
		"%=",
		{ hl = "MiniStatuslineFileinfo", strings = { "%l:%v" } },
		{ hl = mode_hl, strings = { "%P" } },
	})
end

local function statusline_inactive()
	return "%#MiniStatuslineInactive# " .. statusline_filename() .. "%="
end

local function setup_ai()
	local spec_treesitter = require("mini.ai").gen_spec.treesitter
	require("mini.ai").setup({
		mappings = {
			around_next = "aN",
			inside_next = "iN",
			around_last = "aL",
			inside_last = "iL",
		},
		custom_textobjects = {
			F = spec_treesitter({ a = "@function.outer", i = "@function.inner" }),
			c = spec_treesitter({ a = "@class.outer", i = "@class.inner" }),
		},
	})
end

return {
	"echasnovski/mini.nvim",
	lazy = false,
	version = false,
	config = function()
		setup_ai()
		require("mini.align").setup()
		require("mini.cursorword").setup()
		local hipatterns = require("mini.hipatterns")
		hipatterns.setup({
			highlighters = {
				hex_color = hipatterns.gen_highlighter.hex_color(),
			},
		})
		require("mini.indentscope").setup({
			draw = {
				delay = 0,
				animation = function()
					return 0
				end,
			},
			options = {
				try_as_border = true,
			},
			symbol = "│",
		})
		require("mini.jump2d").setup({ view = { dim = true } })
		require("mini.statusline").setup({
			content = {
				active = statusline_active,
				inactive = statusline_inactive,
			},
			use_icons = false,
		})
		require("mini.splitjoin").setup()
		require("mini.surround").setup()
		require("mini.trailspace").setup()

		vim.api.nvim_create_autocmd("BufWritePre", {
			callback = function()
				require("mini.trailspace").trim()
			end,
		})
	end,
}
