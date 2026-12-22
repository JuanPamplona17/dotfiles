return {
  "rcarriga/nvim-notify",
  event = "VeryLazy",
  config = function()
    require('notify').setup({
      timeout = 1000,
      background_colour = "#000000",
    })
    vim.notify = require("notify")
  end
}
