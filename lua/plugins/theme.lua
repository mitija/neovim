return {
  "Shatur/neovim-ayu",
  name = "ayu",
  priority = 1000,
  config = function()
    local function system_bg()
      local handle = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
      if not handle then return "light" end
      local result = handle:read("*a"):gsub("%s+", "")
      handle:close()
      return result == "Dark" and "dark" or "light"
    end

    require("ayu").setup({ mirage = false })
    vim.o.background = system_bg()
    vim.cmd("colorscheme ayu")

    vim.api.nvim_create_autocmd("FocusGained", {
      callback = function()
        local bg = system_bg()
        if vim.o.background ~= bg then
          vim.o.background = bg
          vim.cmd("colorscheme ayu")
        end
      end,
    })
  end,
} 