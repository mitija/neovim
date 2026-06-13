-- Load plugins
require("config.lazy")

-- Set common options
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- Fold options
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = false
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldminlines = 1
vim.opt.foldnestmax = 3

vim.diagnostic.config({
  virtual_text = true,
  float = { border = "rounded", source = true },
  underline = true,
  signs = true,
  update_in_insert = false,
})

require("keymaps")
