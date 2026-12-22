return {
  "stevearc/dressing.nvim",
  event = "VeryLazy",
  opts = {
    input = {
      enabled = true,
      default_prompt = "Entrada: ",
      border = "rounded",
    },
    select = {
      enabled = true,
      backend = { "telescope", "builtin" },
      telescope = require("telescope.themes").get_cursor({
        layout_config = {
          height = 15,
        },
      }),
    },
  },
}
