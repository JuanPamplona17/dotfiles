local ui = require('config.toggle')
local map = vim.keymap.set

-- Navegación entre ventanas
map("n", "<C-h>", "<C-w>h", { desc = "Ir a la ventana izquierda" })
map("n", "<C-l>", "<C-w>l", { desc = "Ir a la ventana derecha" })
map("n", "<C-j>", "<C-w>j", { desc = "Ir a la ventana inferior" })
map("n", "<C-k>", "<C-w>k", { desc = "Ir a la ventana superior" })

-- División de ventanas (Splits)
map("n", "<leader>|", "<cmd>vsplit<cr>", { desc = "Dividir ventana verticalmente" })
map("n", "<leader>-", "<cmd>split<cr>", { desc = "Dividir ventana horizontalmente" })

-- rchivos
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Guardar archivo" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Cerrar ventana / Neovim" })

-- Limpiar resaltado de búsqueda con Escape
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar resaltado de búsqueda" })

-- Modo terminal
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Salir a modo normal en terminal" })

-- Interfaz y utilidades
map("n", "<leader>tw", ui.toggle_wrap, { desc = "Alternar ajuste de línea (Wrap)" })
map("n", "<leader>tf", ui.toggle_autoformat, { desc = "Alternar autoformateo al guardar (global)" })
map("n", "<leader>tF", ui.toggle_autoformat_buffer, { desc = "Alternar autoformateo al guardar (buffer)" })

-- Gestores de paquetes
map("n", "<leader>ps", function() require("lazy").update() end, { desc = "Lazy: Estado / Actualizar" })
map("n", "<leader>pm", "<cmd>Mason<cr>", { desc = "Mason: Gestor de herramientas" })

-- Mover líneas seleccionadas o línea actual (Alt + Shift + J/K)
map("n", "<A-J>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Mover línea abajo" })
map("n", "<A-K>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Mover línea arriba" })
map("i", "<A-J>", "<esc><cmd>m .+1<cr>==gi", { desc = "Mover línea abajo" })
map("i", "<A-K>", "<esc><cmd>m .-2<cr>==gi", { desc = "Mover línea arriba" })
map("v", "<A-J>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Mover selección abajo" })
map("v", "<A-K>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Mover selección arriba" })

-- Mantener selección al indentar en modo visual
map("v", "<", "<gv", { desc = "Desindentar manteniendo selección" })
map("v", ">", ">gv", { desc = "Indentar manteniendo selección" })

-- Diagnósticos LSP
map("n", "<leader>cd", "<cmd>lua vim.diagnostic.setloclist({ open = true })<cr>", { desc = "LSP: Lista de diagnósticos" })

-- Markdown preview
map("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", { desc = "Markdown preview" })
