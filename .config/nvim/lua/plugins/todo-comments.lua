return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = { "BufReadPre", "BufNewFile" },
  opts = {},
  keys = {
    {
      "]t",
      function() require("todo-comments").jump_next() end,
      desc = "Siguiente comentario TODO",
    },
    {
      "[t",
      function() require("todo-comments").jump_prev() end,
      desc = "Anterior comentario TODO",
    },
    {
      "<leader>ft",
      "<cmd>TodoTelescope<cr>",
      desc = "Buscar TODOs en el proyecto (Telescope)",
    },
  },
}
