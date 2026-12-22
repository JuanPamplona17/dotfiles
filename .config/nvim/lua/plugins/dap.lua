return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
    "theHamsta/nvim-dap-virtual-text",
    "jay-babu/mason-nvim-dap.nvim",
  },
  keys = {
    {
      "<leader>db",
      function() require("dap").toggle_breakpoint() end,
      desc = "DAP: Alternar punto de interrupción",
    },
    {
      "<leader>dB",
      function()
        vim.ui.input({ prompt = "Condición de interrupción: " }, function(condition)
          if condition and condition ~= "" then
            require("dap").set_breakpoint(condition)
          end
        end)
      end,
      desc = "DAP: Punto de interrupción condicional",
    },
    {
      "<leader>dc",
      function() require("dap").continue() end,
      desc = "DAP: Iniciar / Continuar",
    },
    {
      "<F5>",
      function() require("dap").continue() end,
      desc = "DAP: Iniciar / Continuar",
    },
    {
      "<leader>do",
      function() require("dap").step_over() end,
      desc = "DAP: Paso sobre instrucción (Step Over)",
    },
    {
      "<F10>",
      function() require("dap").step_over() end,
      desc = "DAP: Paso sobre instrucción (Step Over)",
    },
    {
      "<leader>di",
      function() require("dap").step_into() end,
      desc = "DAP: Entrar en función (Step Into)",
    },
    {
      "<F11>",
      function() require("dap").step_into() end,
      desc = "DAP: Entrar en función (Step Into)",
    },
    {
      "<leader>dO",
      function() require("dap").step_out() end,
      desc = "DAP: Salir de función (Step Out)",
    },
    {
      "<F12>",
      function() require("dap").step_out() end,
      desc = "DAP: Salir de función (Step Out)",
    },
    {
      "<leader>du",
      function() require("dapui").toggle() end,
      desc = "DAP: Alternar panel visual (DAP UI)",
    },
    {
      "<leader>dr",
      function() require("dap").repl.open() end,
      desc = "DAP: Abrir REPL",
    },
    {
      "<leader>dt",
      function()
        require("dap").terminate()
        require("dapui").close()
      end,
      desc = "DAP: Terminar depuración",
    },
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    -- Configuración de nvim-dap-virtual-text
    require("nvim-dap-virtual-text").setup({
      commented = true,
      highlight_changed_variables = true,
    })

    -- Configuración de nvim-dap-ui
    dapui.setup({
      icons = { expanded = "▾", collapsed = "▸", current_frame = "▸" },
      mappings = {
        expand = { "<CR>", "<2-LeftMouse>" },
        open = "o",
        remove = "d",
        edit = "e",
        repl = "r",
        toggle = "t",
      },
      layouts = {
        {
          elements = {
            { id = "scopes", size = 0.35 },
            { id = "breakpoints", size = 0.20 },
            { id = "stacks", size = 0.25 },
            { id = "watches", size = 0.20 },
          },
          size = 40,
          position = "left",
        },
        {
          elements = {
            { id = "repl", size = 0.5 },
            { id = "console", size = 0.5 },
          },
          size = 10,
          position = "bottom",
        },
      },
    })

    -- Apertura y cierre automático de la UI de depuración
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

    -- Iconos y resaltado para puntos de interrupción
    vim.api.nvim_set_hl(0, "DapBreakpoint", { fg = "#e82424" })
    vim.api.nvim_set_hl(0, "DapLogPoint", { fg = "#61afef" })
    vim.api.nvim_set_hl(0, "DapStopped", { fg = "#98bb6c", bold = true })

    vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DapBreakpoint", linehl = "", numhl = "" })
    vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DapBreakpoint", linehl = "", numhl = "" })
    vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "DapBreakpoint", linehl = "", numhl = "" })
    vim.fn.sign_define("DapLogPoint", { text = "", texthl = "DapLogPoint", linehl = "", numhl = "" })
    vim.fn.sign_define("DapStopped", { text = "", texthl = "DapStopped", linehl = "Visual", numhl = "" })

    -- Integración de Mason para adaptadores DAP
    require("mason-nvim-dap").setup({
      ensure_installed = {
        "debugpy",          -- Python
        "codelldb",         -- C / C++ / Rust
        "js-debug-adapter", -- JavaScript / TypeScript
        "php-debug-adapter",-- PHP (Xdebug)
      },
      automatic_installation = true,
      handlers = {},
    })
  end,
}
