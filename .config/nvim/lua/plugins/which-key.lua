return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    spec = {
      { "<leader>b", group = "Buffer" },
      { "<leader>c", group = "Código / LSP" },
      { "<leader>d", group = "Depuración (DAP)" },
      { "<leader>f", group = "Buscar (Telescope)" },
      { "<leader>g", group = "Git / Neogit" },
      { "<leader>h", group = "Git Hunks" },
      { "<leader>p", group = "Paquetes (Lazy/Mason)" },
      { "<leader>t", group = "Alternar / Terminal" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Atajos locales del buffer",
    },
  },
}
