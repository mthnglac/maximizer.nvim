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

--- Sets the key that maximizes and restores, and defines `:MaximizeToggle`. Call it once, from your config; without
--- it there is neither the key nor the command.
---
--- **Options**
--- - `keymap` = `"<Space>m"`: maximizes the window and restores the layout, in normal mode.
--- - `disable_keymaps` = `false`: with `true` no key is set, only the command.
---
--- ```lua
--- require("maximizer").setup({ keymap = "<leader>m" })
---
--- -- or only the command, with a key of your own
--- require("maximizer").setup({ disable_keymaps = true })
--- vim.keymap.set("n", "<C-w>z", "<Cmd>MaximizeToggle<CR>")
--- ```
---@param opts? maximizer.Options
---@see maximizer.toggle
function M.setup(opts)
	local options = vim.tbl_deep_extend("force", {}, default_opts, opts or {}) --[[@as table]]
	if not options.disable_keymaps then
		keymaps.setup_keymaps(options, actions.toggle)
	end
	commands.setup_commands(actions.toggle)
end

--- Maximizes the current window, or restores the layout when a window of this tab page is maximized.
---
--- - Restoring gives every window the size it had before; they are not just made equal.
--- - The other windows stay open, as small as Nvim allows.
--- - Each tab page has its own state.
--- - Closing the maximized window ends it, and the others share the space.
---
--- `vim.t.maximized` is `true` in between, for a statusline:
---
--- ```lua
--- require("lualine").setup({
---   sections = { lualine_a = { "mode", function() return vim.t.maximized and "MAX" or "" end } },
--- })
--- ```
---@see maximizer.setup
function M.toggle()
	actions.toggle()
end

return M
