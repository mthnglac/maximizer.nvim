local M = {}

--- Sets the key that maximizes and restores.
---@param opts table options with the defaults filled in
---@param toggle_fn fun()
function M.setup_keymaps(opts, toggle_fn)
	vim.keymap.set("n", opts.keymap, toggle_fn, {
		desc = "Maximize/restore window",
		noremap = true,
		silent = true,
	})
end

return M
