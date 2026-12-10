# Aazerra's Neovim Configuration

A personal, modular Neovim configuration built on [`lazy.nvim`](https://github.com/folke/lazy.nvim).

## Features

- **Plugin manager:** [lazy.nvim](https://github.com/folke/lazy.nvim)
- **Colorscheme:** [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) (dark, transparent)
- **Statusline:** [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- **Fuzzy finder:** [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- **File explorer:** [oil.nvim](https://github.com/stevearc/oil.nvim) (vim-style directory editing)
- **File marks:** [harpoon](https://github.com/ThePrimeagen/harpoon)
- **LSP:** [mason.nvim](https://github.com/mason-org/mason.nvim) + [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) + [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- **Completion:** [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) with LuaSnip
- **Syntax:** [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) with textobjects + context
- **Git:** [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- **Notifications:** [nvim-notify](https://github.com/rcarriga/nvim-notify)
- **Commenting:** [Comment.nvim](https://github.com/numToStr/Comment.nvim)
- **Keymap hints:** [which-key.nvim](https://github.com/folke/which-key.nvim)

## Requirements

- Neovim 0.10+ (uses `vim.lsp.config`, `vim.uv`)
- A Nerd Font (for icons in lualine, telescope, gitsigns)
- Git
- A C compiler (for Treesitter parsers)

## Installation

1. Back up your existing config (if any):

   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   mv ~/.local/share/nvim ~/.local/share/nvim.bak
   mv ~/.local/state/nvim ~/.local/state/nvim.bak
   mv ~/.cache/nvim ~/.cache/nvim.bak
   ```

2. Clone this repository:

   ```bash
   git clone <this-repo> ~/.config/nvim
   ```

3. Launch Neovim. lazy.nvim will bootstrap itself and install the plugins on first start.

   ```bash
   nvim
   ```

4. Install the configured LSP servers via Mason:

   ```vim
   :Mason
   ```

   Servers ensured automatically: `lua_ls`, `rust_analyzer`, `pylsp`.

## Configuration Structure

```
~/.config/nvim/
├── init.lua              # Entry point, requires "config"
├── lazy-lock.json        # lazy.nvim plugin lockfile
├── README.md
└── lua/
    ├── config/
    │   ├── init.lua      # Loads lazy, options, augroups
    │   ├── lazy.lua      # lazy.nvim bootstrap + setup
    │   ├── options.lua   # Editor options
    │   ├── augroups.lua  # Autocmds (Treesitter folding, LSP keymaps)
    │   └── binds.lua     # General keymaps
    └── plugins/
        ├── oil.lua
        ├── harpoon.lua
        ├── telescope.lua
        ├── lsp.lua
        ├── gruvbox.lua
        ├── lualine.lua
        ├── whichkey.lua
        ├── gitsigns.lua
        ├── treesitter.lua
        ├── treesitter-context.lua
        ├── notify.lua
        └── comment.lua
```

## Leader Keys

- **Leader:** `<Space>`
- **Local leader:** `\`

## Keybindings

### General

| Key | Action |
|-----|--------|
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move between splits (left/down/up/right) |
| `<leader>vs` | Vertical split |
| `v` `J` / `v` `K` | Move selected lines down / up |
| `n` `J` | Join lines, keep cursor position |
| `n` `<C-d>` / `<C-u>` | Scroll half page down / up, centered |
| `n` `n` / `N` | Next / previous search match, centered |
| `x` `<leader>p` | Paste without overwriting the yank register |
| `n`/`v` `<leader>y` | Yank to system clipboard |
| `n` `<leader>Y` | Yank line to system clipboard |
| `n`/`v` `<leader>d` | Delete without yanking |
| `i` `<C-c>` | Exit insert mode |
| `n` `Q` | No-op (disable Ex mode) |
| `n` `<leader>k` / `<leader>j` | Next / previous location list entry |

### Oil (file explorer)

| Key | Action |
|-----|--------|
| `-` | Open parent directory in Oil |

### Harpoon

| Key | Action |
|-----|--------|
| `<C-a>` | Add current file to harpoon list |
| `<C-e>` | Toggle harpoon quick menu |
| `<C-n>` | Navigate to next harpooned file |
| `<C-p>` | Navigate to previous harpooned file |

### Telescope

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search project text) |
| `<leader>fb` | Find open buffers |
| `<leader>fr` | Find recent files |
| `<leader>ft` | Find Git-tracked files |
| `<leader>le` | Find LSP diagnostics |

### LSP (attached to buffers with an active language server)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `<leader>lr` | Find references |
| `<leader>ln` | Rename symbol |
| `<leader>la` | Code actions |
| `<leader>ld` | Show line diagnostics in float |
| `<leader>lf` | Format buffer |

### Completion (nvim-cmp)

| Key | Action |
|-----|--------|
| `<C-p>` / `<C-n>` | Previous / next completion item |
| `<Tab>` / `<S-Tab>` | Next / previous item |
| `<C-Space>` | Trigger completion |
| `<C-y>` / `<CR>` | Confirm selection |

### Treesitter textobjects

| Key | Action |
|-----|--------|
| `af` / `if` | Around / inside function |
| `ac` / `ic` | Around / inside class |
| `aa` / `ia` | Around / inside argument/parameter |
| `ai` / `ii` | Around / inside conditional |
| `al` / `il` | Around / inside loop |
| `]m` / `[m` | Next / previous function start |
| `]]` / `[[` | Next / previous class start |
| `]a` / `[a` | Next / previous argument |
| `]M` / `[M` | Next / previous function end |
| `][` / `[]` | Next / previous class end |
| `<leader>sp` / `<leader>sP` | Swap with next / previous parameter |
| `<leader>sf` / `<leader>sF` | Swap with next / previous function |

### Treesitter context

| Key | Action |
|-----|--------|
| `[c` | Jump to Treesitter context (also bound in `binds.lua`) |

## Editor Options

- Relative line numbers + cursor line highlight
- 4-space indentation (`expandtab`, `shiftwidth=4`)
- No swap/backup files; persistent undo in `~/.cache/nvim/undodir`
- `colorcolumn` at 80 characters
- `scrolloff` of 8
- Treesitter-based folding and indentation
- `mapleader` is `<Space>`, `maplocalleader` is `\`

## Plugin Management

All plugins are managed by [lazy.nvim](https://github.com/folke/lazy.nvim).

Common lazy.nvim commands:

| Command | Action |
|---------|--------|
| `:Lazy` | Show the plugin manager UI |
| `:Lazy install` | Install plugins |
| `:Lazy update` | Update plugins |
| `:Lazy clean` | Remove unused plugins |
| `:Lazy check` | Check for plugin updates |

Plugin updates are checked automatically in the background (notifications disabled).

## LSP Servers

Configured and auto-installed via Mason:

- `lua_ls` — Lua language server (recognizes Neovim globals like `vim`, `bit`, `it`, `describe`)
- `rust_analyzer` — Rust
- `pylsp` — Python (with `flake8` plugin enabled)

Additional servers can be installed manually through `:Mason`.

## License

Personal configuration. Feel free to borrow ideas, but this is tailored to my own workflow.

