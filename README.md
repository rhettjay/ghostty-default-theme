# ghostty-default.nvim

A Neovim colorscheme derived from the [XML theme for ghostty](https://raw.githubusercontent.com/mbadolato/iTerm2-Color-Schemes/master/schemes/Ghostty%20Default%20Style%20Dark.itermcolors).
<img width="2706" height="1934" alt="image" src="https://github.com/user-attachments/assets/4a3975f2-306f-4a20-a05d-2e4af935cdd2" />


## Install

If your lazy.nvim config imports plugin spec files from `lua/plugins`, add this file:

```lua
-- ~/.config/nvim/lua/plugins/ghostty-default.lua
return {
  {
    "rhettjay/ghostty-default.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("ghostty_default")
    end,
  },
}
```

## Configure

```lua
require("ghostty_default").setup({
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    functions = {},
    keywords = {},
    variables = {},
  },
})

vim.cmd.colorscheme("ghostty-default")
```

The palette is available to other plugins:

```lua
local colors = require("ghostty_default").palette()
```

Configuration directly in the import:
```lua
return {
  {
    "rhettjay/ghostty-default.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("ghostty_default").setup({
        transparent = false,
        terminal_colors = true,
      })

      vim.cmd.colorscheme("ghostty-default")
    end,
  },
}
```


