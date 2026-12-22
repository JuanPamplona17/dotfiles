return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  ---@module "ibl"
  ---@type ibl.config
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    scope = {
      enabled = true,
      show_start = false,
      show_end = false
    }
  },
}
