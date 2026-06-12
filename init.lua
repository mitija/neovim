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

-- Show diagnostics in a floating window on cursor hold
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line('.') - 1 })
    if diagnostics and diagnostics[1] then
      vim.api.nvim_echo({{diagnostics[1].message, "WarningMsg"}}, false, {})
    end
  end
})

require("keymaps")
