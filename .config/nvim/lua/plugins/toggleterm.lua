return {
  'akinsho/toggleterm.nvim',
  version = "*",
  opts = {},
  keys = {
    {
      mode = "n",
      "<leader>tt",
      function() require("toggleterm").toggle() end,
      desc = "toggle terminal horizontal"
    }
  }
}
