return {
  "ellisonleao/gruvbox.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.background = "dark"
    require("gruvbox").setup({
      transparent_mode = true,
      overrides = {
          TelescopeBorder = { fg = "#665c54" },
          TelescopePromptBorder = { fg = "#d79921" },
      },
    })
    vim.cmd.colorscheme("gruvbox")
  end,
}
