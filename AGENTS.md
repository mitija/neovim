# AGENTS.md

## Context
This is my neovim configuration folder

## Structure

- **Entry**: `init.lua` → loads `config.lazy` then sets global options, then loads `keymaps`
- **Plugin manager**: lazy.nvim (`lua/config/lazy.lua`), auto-imports all `lua/plugins/*.lua`
- **Keymaps**: `lua/keymaps.lua`
- **Lock file**: `lazy-lock.json` (pinned plugin versions)

## Conventions

- To disable a plugin, rename its file to `*.lua.disabled` (lazy.nvim only loads `*.lua`)
- Each plugin file returns a single lazy.nvim spec table
- New LSP servers go in `lua/plugins/lsp.lua` inside the existing `config` function

## Plugin notes

- **Completion**: blink.cmp (`lua/plugins/blink.lua`). nvim-cmp is disabled — do not add nvim-cmp config.
- **LSP**: Only Pyright is configured (Python). Add more servers using `vim.lsp.config()` + `vim.lsp.enable()` in `lsp.lua`.
- **Treesitter**: `ensure_installed` list in `lua/plugins/treesitter.lua` — add parsers there, not elsewhere. Uses `branch = "main"`.
- **Theme**: Ayu light (`lua/plugins/theme.lua`). Set `mirage = true` for Ayu Mirage variant.
- **Copilot**: Tab to accept, Ctrl-n/p to cycle suggestions.
- **Venv-selector**: `<leader>vs` to select venv, `<leader>vc` for cached. Uses the `main` branch.

## Keybindings

- `<leader>f` — toggle neo-tree file explorer
- `<leader>ff` / `<leader>fg` / `<leader>fb` / `<leader>fh` — Telescope find files / live grep / buffers / help
- `<leader>bn` / `<leader>bp` / `<leader>bd` — next / previous / delete buffer
- `gd` / `gr` / `K` / `<leader>rn` / `<leader>ca` / `[d` / `]d` — LSP (set in `LspAttach` autocmd in `lsp.lua`)
- `<C-]>` — Copilot dismiss (insert mode)
- `gf` — follow markdown link (normal mode, buffer-local in markdown files, `keymaps.lua`)

## Verification

No tests, lint, or CI. After changes, restart Neovim and run `:Lazy` to check plugin health, `:checkhealth` for diagnostics.
