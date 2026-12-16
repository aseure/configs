local uv_script = require("uv_script")

local function helm_filetype(path)
	if vim.fs.root(path, "Chart.yaml") then
		return "helm"
	end
end

vim.filetype.add({
	pattern = {
		[".*/templates/.*%.ya?ml"] = helm_filetype,
		[".*/templates/.*%.tpl"] = helm_filetype,
		[".*"] = {
			function(_, bufnr)
				if uv_script.is_uv_script(bufnr) then
					return "python"
				end
			end,
			{ priority = -math.huge },
		},
	},
})
