local function indent_gitconfig_line(line)
	local content = vim.trim(line)
	if content == "" or content:sub(1, 1) == "[" then
		return content
	end
	return "\t" .. content
end

local function format_gitconfig(_, _, lines, callback)
	callback(nil, vim.tbl_map(indent_gitconfig_line, lines))
end

return {
	"stevearc/conform.nvim",
	opts = {
		mode = "normal",
		formatters = {
			gitconfig = { format = format_gitconfig },
		},
		formatters_by_ft = {
			bash = { "shfmt" },
			eelixir = { "mix" },
			elixir = { "mix" },
			gitconfig = { "gitconfig" },
			heex = { "mix" },
			html = { "prettier" },
			javascript = { "prettier" },
			javascriptreact = { "prettier" },
			json = { "prettier" },
			jsonc = { "prettier" },
			lua = { "stylua" },
			css = { "prettier" },
			markdown = { "prettier" },
			python = { "ruff_organize_imports", "ruff_format" },
			scss = { "prettier" },
			typescript = { "prettier" },
			typescriptreact = { "prettier" },
			yaml = { "prettier" },
		},
		format_on_save = {
			timeout_ms = 1000,
			lsp_format = "fallback",
		},
	},
}
