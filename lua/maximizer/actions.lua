-- The state is kept per tab page, in `vim.t`: `maximized`, `maximized_win` and `restore_cmd`.
local M = {}

--- Forgets the state when the maximized window is closed. There is no layout to restore without it, so the
--- windows that are left, which were squeezed, share the space.
---@param win integer
---@param tab integer
local function end_with_window(win, tab)
  vim.api.nvim_create_autocmd("WinClosed", {
    group = vim.api.nvim_create_augroup("maximizer_" .. win, { clear = true }),
    pattern = tostring(win),
    once = true,
    callback = vim.schedule_wrap(function() -- the window is still there during the event
      if not vim.api.nvim_tabpage_is_valid(tab) or vim.t[tab].maximized_win ~= win then
        return
      end
      vim.t[tab].restore_cmd = nil
      vim.t[tab].maximized = false
      vim.t[tab].maximized_win = nil
      vim.api.nvim_win_call(vim.api.nvim_tabpage_get_win(tab), function()
        vim.cmd("wincmd =")
      end)
    end),
  })
end

--- Gives the current window as much of the screen as the others can spare, and remembers the sizes of all windows
--- of the tab page. Sets `vim.t.maximized`.
---
--- Does nothing when a window of this tab page is maximized already, also when the cursor is in another one.
---@see maximizer.actions.restore
function M.maximize()
  if vim.t.maximized then return end

  local win = vim.api.nvim_get_current_win()
  
  -- Save the command to restore all window layouts
  vim.t.restore_cmd = vim.fn.winrestcmd()
  
  vim.t.maximized_win = win
  vim.t.maximized = true
  end_with_window(win, vim.api.nvim_get_current_tabpage())

  -- Cleaner maximize commands (wincmd _ = height, wincmd | = width)
  vim.cmd("wincmd _")
  vim.cmd("wincmd |")
end

--- Puts every window of the tab page back to the size it had before `maximize`, and clears `vim.t.maximized`. Does
--- nothing when no window is maximized.
---
--- Windows opened or closed in between are not part of the remembered layout, so the sizes can differ then.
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

--- Maximizes the current window, or restores the layout when a window of this tab page is maximized.
---@see maximizer.toggle for the public one, which does the same
function M.toggle()
  if vim.t.maximized then
    M.restore()
  else
    M.maximize()
  end
end

return M
