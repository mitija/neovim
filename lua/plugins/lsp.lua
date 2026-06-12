return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lspconfig = require("lspconfig")

    -- Basic Pyright setup
    lspconfig.pyright.setup({
      settings = {
        python = {
          analysis = {
            typeCheckingMode = "basic", -- or "strict" for stricter type checks
          },
        },
      },
    })
    -- Add more languages here later if you want
  end,
} 