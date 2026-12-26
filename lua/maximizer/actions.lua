-- The state is kept per tab page, in `vim.t`: `maximized`, `maximized_win` and `restore_cmd`.
local M = {}

--- Gives the current window as much of the screen as the others can spare, and remembers the sizes of all
--- windows. Does nothing when a window of this tab page is maximized already.
---@see maximizer.actions.restore
function M.maximize()
  if vim.t.maximized then return end

  local win = vim.api.nvim_get_current_win()
  
  -- Save the command to restore all window layouts
  vim.t.restore_cmd = vim.fn.winrestcmd()
  
  vim.t.maximized_win = win
  vim.t.maximized = true

  -- Cleaner maximize commands (wincmd _ = height, wincmd | = width)
  vim.cmd("wincmd _")
  vim.cmd("wincmd |")
end

--- Puts every window back to the size it had before `maximize`. Does nothing when no window is maximized.
---@see maximizer.actions.maximize
function M.restore()
  if not vim.t.maximized then return end

  -- Run the saved layout restore command
  if vim.t.restore_cmd then
    vim.cmd(vim.t.restore_cmd)
  end

  -- Clear variables
  vim.t.restore_cmd = nil
  vim.t.maximized = false
  vim.t.maximized_win = nil
end

--- Maximizes, or restores when a window of this tab page is maximized.
function M.toggle()
  if vim.t.maximized then
    M.restore()
  else
    M.maximize()
  end
end

return M
