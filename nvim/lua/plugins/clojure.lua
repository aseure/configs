return {
	{
		"Olical/conjure",
		ft = { "clojure" },
		init = function()
			vim.g["conjure#filetypes"] = { "clojure" }
			vim.g["conjure#client#clojure#nrepl#connection#auto_repl#cmd"] = "clojure -M:nrepl --port $port"
			vim.g["conjure#client#clojure#nrepl#connection#auto_repl#hidden"] = true
			vim.g["conjure#mapping#doc_word"] = false
			vim.g["conjure#mapping#def_word"] = false
		end,
	},
	{
		"julienvincent/nvim-paredit",
		ft = { "clojure" },
		opts = {},
	},
}
