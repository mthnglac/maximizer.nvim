--- maximizer.nvim: give one window the whole screen, and get the layout back.

local actions = require("maximizer.actions")
local keymaps = require("maximizer.keymaps")
local commands = require("maximizer.commands")

--- What `setup` takes. Everything is optional.
---@class maximizer.Options
---@field keymap? string maximizes and restores, in normal mode (default: "<Space>m")
---@field disable_keymaps? boolean set no key, only the command (default: false)

local default_opts = {
	keymap = "<Space>m",
	disable_keymaps = false,
}

local M = {}

--- Sets the key that maximizes and restores, and the `:MaximizeToggle` command. Call it once, from your config.
---
--- ```lua
--- require("maximizer").setup({ keymap = "<leader>m" })
--- ```
---@param opts? maximizer.Options what is left out keeps its default
---@see maximizer.toggle
function M.setup(opts)
	local options = vim.tbl_deep_extend("force", {}, default_opts, opts or {}) --[[@as table]]
	if not options.disable_keymaps then
		keymaps.setup_keymaps(options, actions.toggle)
	end
	commands.setup_commands(actions.toggle)
end

--- Maximizes the current window, or restores the layout when a window of this tab page is maximized.
--- `vim.t.maximized` says which of the two it is, for a statusline.
---
--- ```lua
--- vim.keymap.set("n", "<leader>z", require("maximizer").toggle)
--- ```
function M.toggle()
	actions.toggle()
end

return M
