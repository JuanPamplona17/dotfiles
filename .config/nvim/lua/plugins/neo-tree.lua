return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  keys = {
    {
      "<leader>e",
      function() require("neo-tree.command").execute({ toggle = true }) end,
      desc = "Toggle NeoTree",
      mode = "n"
    },
  },
  opts = {
    window = {
      position = "right",
      width = 32
    },
  },
}
