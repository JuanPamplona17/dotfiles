return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require('kanagawa').setup({
        transparent = true,
        dimInactive = false,
        theme = "dragon",
        background = {
          dark = "dragon"
        },
        overrides = function()
          return {
            -- VENTANAS FLOTANTES
            FloatBorder         = { bg = "NONE" },
            -- TELESCOPE
            TelescopeBorder     = { bg = "NONE" },
            -- MARGEN IZQUIERDO
            SignColumn          = { bg = "NONE" },
            LineNr              = { bg = "NONE" },
            CursorLineNr        = { bg = "NONE" },
            FoldColumn          = { bg = "NONE" },
            -- DIAGNÓSTICO
            DiagnosticSignError = { bg = "NONE" },
            DiagnosticSignWarn  = { bg = "NONE" },
            DiagnosticSignInfo  = { bg = "NONE" },
            DiagnosticSignHint  = { bg = "NONE" },
            -- GITSIGNS
            GitSignsAdd         = { bg = "NONE" },
            GitSignsChange      = { bg = "NONE" },
            GitSignsDelete      = { bg = "NONE" },
          }
        end,
      })
      vim.cmd("colorscheme kanagawa")
    end
  }
}
