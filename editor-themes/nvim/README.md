# Neovim — Osaka Night

`./install.sh -c nvim` copies `colors/osaka.lua` to `~/.config/nvim/colors/osaka.lua`.

Enable:

```lua
vim.cmd.colorscheme("osaka")
```

Or in `init.vim`:

```vim
colorscheme osaka
```

Requires Neovim **0.9+** (uses `vim.hl` / `@treesitter` groups). Works with or without Treesitter; highlights degrade gracefully.
