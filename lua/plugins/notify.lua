return {
  "rcarriga/nvim-notify",
  lazy = false,
  opts = {
    timeout = 2500,
    background_colour = "#282828",
    top_down = false,
  },
  config = function(_, opts)
    local notify = require("notify")
    notify.setup(opts)
    vim.notify = notify
  end,
}
