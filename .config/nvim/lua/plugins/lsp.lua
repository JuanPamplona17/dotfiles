return {
  'neovim/nvim-lspconfig',
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    -- Keymaps al conectar LSP a un buffer
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
      callback = function(args)
        local map = function(mode, keys, func, desc)
          vim.keymap.set(mode, keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
        end

        map('n', 'K', vim.lsp.buf.hover, "Hover información")
        map('n', 'gd', vim.lsp.buf.definition, "Ir a definición")
        map('n', 'gD', vim.lsp.buf.declaration, "Ir a declaración")
        map('n', 'gi', vim.lsp.buf.implementation, "Ir a implementación")
        map('n', 'go', vim.lsp.buf.type_definition, "Definición de tipo")
        map('n', 'gr', vim.lsp.buf.references, "Buscar referencias")
        map('n', 'gs', vim.lsp.buf.signature_help, "Ayuda de firma")
        map('n', 'gl', vim.diagnostic.open_float, "Diagnóstico flotante")

        -- Renombrar y Acciones de código
        map('n', '<leader>cr', vim.lsp.buf.rename, "Renombrar símbolo")
        map('n', '<leader>ca', vim.lsp.buf.code_action, "Acción de código")
      end,
    })

    -- Estilo y presentación de diagnósticos
    vim.diagnostic.config({
      virtual_text = true,
      severity_sort = true,
      float = {
        style = 'minimal',
        border = 'rounded',
        header = '',
        prefix = '',
      },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = '✘',
          [vim.diagnostic.severity.WARN] = '',
          [vim.diagnostic.severity.HINT] = '⚑',
          [vim.diagnostic.severity.INFO] = '»',
        },
      },
    })

    -- Capacidades globales para autocompletado con nvim-cmp
    vim.lsp.config('*', {
      capabilities = require('cmp_nvim_lsp').default_capabilities(),
    })

    -- Configuraciones específicas por servidor
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          runtime = { version = 'LuaJIT' },
          diagnostics = {
            globals = { 'vim' },
          },
          workspace = {
            library = vim.api.nvim_get_runtime_file("", true),
            checkThirdParty = false,
          },
          telemetry = { enable = false },
        },
      },
    })

    --[[ vim.lsp.config('intelephense', {
      cmd = { "intelephense", "--stdio" },
      filetypes = { "php" },
      root_markers = { '.git', 'composer.json' },
      init_options = {
        globalStoragePath = vim.fn.stdpath("data") .. "/intelephense",
      },
      settings = {
        intelephense = {},
      },
    }) ]]

    vim.lsp.config('emmet_ls', {
      filetypes = {
        'html',
        'css',
        'sass',
        'scss',
        'javascriptreact',
        'typescriptreact',
        'php',
      },
    })

    -- Habilitar los servidores de lenguaje solicitados
    local servers = {
      "lua_ls",
      "ts_ls",
      "html",
      "cssls",
      "emmet_ls",
      "phpantom_lsp",
      "pylsp",
      "bashls",
      "yamlls",
      "djlsp",
    }

    for _, server in ipairs(servers) do
      vim.lsp.enable(server)
    end
  end,
}
