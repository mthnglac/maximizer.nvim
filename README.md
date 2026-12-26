<div align="center">

<img src="assets/icon.svg" width="140" alt="">

# maximizer.nvim

Give one window the whole screen, and get your layout back with the same key.

[![CI](https://github.com/mthnglac/maximizer.nvim/actions/workflows/ci.yml/badge.svg)](https://github.com/mthnglac/maximizer.nvim/actions/workflows/ci.yml) [![Neovim 0.11+](https://img.shields.io/badge/Neovim-0.11%2B-57A143?logo=neovim&logoColor=white)](https://neovim.io) [![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

</div>

Splits are great until you want to read one of them. Press `<Space>m` to maximize the window, and again to put
every window back to the size it had.

| Before | `<Space>m` |
|---|---|
| ![Three windows side by side](assets/before.png) | ![The left window fills the screen, the statusline says MAX](assets/after.png) |

## Features

- **One key, both ways.** The same key maximizes and restores.
- **Your layout comes back exactly.** The sizes of all windows are remembered, not just made equal.
- **One per tab.** Each tab page has its own maximized window.
- **Closing is fine.** Close the maximized window, and the others share the space.
- **Shows in your statusline**, if you want, through `vim.t.maximized`.
- No dependencies, about a hundred lines of Lua.

## Installation

Needs Neovim 0.11 or later. With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
	"mthnglac/maximizer.nvim",
	opts = {},
}
```

## Usage

| | |
|---|---|
| `<Space>m` | maximize the window, or restore the layout |
| `:MaximizeToggle` | the same as a command |
| `require("maximizer").toggle()` | the same from Lua |

## Options

The defaults:

```lua
require("maximizer").setup({
	keymap = "<Space>m", -- in normal mode
	disable_keymaps = false, -- true: set no key, only the command
})
```

## Statusline

`vim.t.maximized` is true while a window of the tab is maximized. With
[lualine.nvim](https://github.com/nvim-lualine/lualine.nvim):

```lua
local function maximized()
	return vim.t.maximized and "MAX" or ""
end

require("lualine").setup({
	sections = { lualine_a = { "mode", maximized } },
})
```

`:help maximizer` has all of this inside Neovim.

## Tests

```sh
nvim --headless --cmd "set rtp+=." -c "PlenaryBustedDirectory tests/"
```

They need [plenary.nvim](https://github.com/nvim-lua/plenary.nvim); the plugin itself has no dependencies.
