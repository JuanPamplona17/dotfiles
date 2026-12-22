return {
  'williamboman/mason.nvim',
  dependencies = { 'williamboman/mason-lspconfig.nvim' },
  cmd = "Mason",
  config = function()
    require('mason').setup({
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    require('mason-lspconfig').setup({
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "html",
        "cssls",
        "phpantom_lsp",
        "emmet_ls",
        "yamlls",
        "pylsp",
      },
      automatic_installation = true,
    })
  end,
}
