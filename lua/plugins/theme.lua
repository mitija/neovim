return {
  "Shatur/neovim-ayu",
  name = "ayu",
  priority = 1000,
  config = function()
    require("ayu").setup({
      mirage = false, -- Set to true if you prefer Ayu Mirage
    })
    vim.o.background = "light"
    vim.cmd("colorscheme ayu")
  end,
} 