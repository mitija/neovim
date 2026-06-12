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

- **LSP**: Only Pyright is configured (Python). Add more servers using `vim.lsp.config()` + `vim.lsp.enable()` in `lsp.lua`.
- **Treesitter**: `ensure_installed` list in `lua/plugins/treesitter.lua` — add parsers there, not elsewhere.
- **Theme**: Ayu light (`lua/plugins/theme.lua`). Set `mirage = true` for Ayu Mirage variant.
- **Copilot**: Tab to accept, Ctrl-n/p to cycle suggestions.
- **Venv-selector**: `<leader>vs` to select venv, `<leader>vc` for cached. Uses the `main` branch.

## Verification

No tests, lint, or CI. After changes, restart Neovim and run `:Lazy` to check plugin health, `:checkhealth` for diagnostics.
