# Neovim Configuration

Hello! Thank you for checking out my personal Neovim configuration built with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Requirements

- Neovim >= 0.11
- A [Nerd Font](https://www.nerdfonts.com/)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (for Telescope live grep)
- Python 3 with [pyright](https://github.com/microsoft/pyright) (for LSP)

## Plugins

| Plugin | Purpose |
|---|---|
| [blink.cmp](https://github.com/saghen/blink.cmp) | Autocompletion |
| [copilot.lua](https://github.com/zbirenbaum/copilot.lua) | GitHub Copilot |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP (Pyright) |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting & indentation |
| [neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim) | File explorer |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [mini.pairs](https://github.com/echasnovski/mini.pairs) | Auto pairs |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) | Markdown rendering |
| [venv-selector.nvim](https://github.com/linux-cultist/venv-selector.nvim) | Python venv selection |
| [neovim-ayu](https://github.com/Shatur/neovim-ayu) | Ayu colorscheme (auto light/dark) |

## Keybindings

| Key | Action |
|---|---|
| `<leader>f` | Toggle file explorer |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>bn` / `bp` / `bd` | Next / previous / delete buffer |
| `<leader>vs` | Select Python venv |
| `<leader>vc` | Select cached venv |
| `gd` | Go to definition |
| `gr` | References |
| `K` | Hover documentation |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `[d` / `]d` | Previous / next diagnostic |
| `<Tab>` | Accept Copilot suggestion |
| `<C-n>` / `<C-p>` | Next / previous Copilot suggestion |
| `gf` | Follow markdown link |

## Installation

```bash
git clone https://github.com/<your-username>/nvim-config.git ~/.config/nvim
nvim
```

Plugins will be installed automatically on first launch.

## License

[GPLv3](LICENSE)
