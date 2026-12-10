local M = {}

local multicursor_ns = vim.api.nvim_create_namespace("nvim.multicursor")

local added_cursors = {}

local function has_multicursors()
	return #vim.api.nvim_buf_get_extmarks(0, multicursor_ns, 0, -1, { limit = 1 }) > 0
end

local function remember_word_under_cursor()
	vim.b.multicursor_next_pattern = "\\<" .. vim.fn.expand("<cword>") .. "\\>"
	vim.cmd("normal! viwo\27")
end

local function add_cursor_and_go_to_next_match()
	local cursor = vim.api.nvim_win_get_cursor(0)
	local id = vim.api.nvim_buf_set_extmark(0, multicursor_ns, cursor[1] - 1, cursor[2], {})
	table.insert(added_cursors[vim.api.nvim_get_current_buf()], id)
	vim.fn.search(vim.b.multicursor_next_pattern, "w")
end

local function pop_last_added_cursor()
	local stack = added_cursors[vim.api.nvim_get_current_buf()] or {}
	while #stack > 0 do
		local id = table.remove(stack)
		local position = vim.api.nvim_buf_get_extmark_by_id(0, multicursor_ns, id, {})
		if #position > 0 then
			vim.api.nvim_buf_del_extmark(0, multicursor_ns, id)
			return position
		end
	end
end

function M.select_next_occurrence()
	if not has_multicursors() then
		added_cursors[vim.api.nvim_get_current_buf()] = {}
		remember_word_under_cursor()
	end
	add_cursor_and_go_to_next_match()
end

function M.unselect_last_occurrence()
	local position = pop_last_added_cursor()
	if position then
		vim.api.nvim_win_set_cursor(0, { position[1] + 1, position[2] })
	end
end

return M
