-- Setup lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Import all plugins from lua/plugins/*.lua
  { import = "plugins" },
}, {
  -- Any custom lazy.nvim configuration can go here
  change_detection = {
    notify = false,
  },
})

