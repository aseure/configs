local function configure_repl()
	vim.g["conjure#filetypes"] = { "clojure" }
	vim.g["conjure#client#clojure#nrepl#connection#auto_repl#cmd"] = "clojure -M:nrepl --port $port"
	vim.g["conjure#client#clojure#nrepl#connection#auto_repl#hidden"] = true
	vim.g["conjure#log#botright"] = true
	vim.g["conjure#log#jump_to_latest#enabled"] = true
	vim.g["conjure#log#jump_to_latest#cursor_scroll_position"] = "last"
end

local function disable_mappings_handled_by_lsp()
	vim.g["conjure#mapping#doc_word"] = false
	vim.g["conjure#mapping#def_word"] = false
end

local function map_root_form_eval_shortcut()
	vim.api.nvim_create_autocmd("FileType", {
		pattern = "clojure",
		callback = function(args)
			vim.keymap.set("n", "<localleader>,", "<cmd>ConjureEvalRootForm<cr>", {
				buffer = args.buf,
				desc = "Evaluate root form",
			})
		end,
	})
end

return {
	{
		"Olical/conjure",
		ft = { "clojure" },
		init = function()
			configure_repl()
			disable_mappings_handled_by_lsp()
			map_root_form_eval_shortcut()
		end,
	},
	{
		"julienvincent/nvim-paredit",
		ft = { "clojure" },
		opts = {},
	},
}
