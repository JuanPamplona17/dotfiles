-- Resalta texto cuando haces yank (copiar)
vim.api.nvim_create_autocmd("TextYankPost", {
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({
      higroup = "IncSearch",
      timeout = 150,
    })
  end,
})

-- Restaurar posición del cursor al volver a abrir un archivo
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Quitar espacios en blanco al guardar (preservando cursor y omitiendo markdown)
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    local ft = vim.bo.filetype
    if ft == "markdown" or ft == "diff" or ft == "mail" then
      return
    end
    local cursor = vim.api.nvim_win_get_cursor(0)
    vim.cmd([[%s/\s\+$//e]])
    pcall(vim.api.nvim_win_set_cursor, 0, cursor)
  end,
})

-- Opciones de indentación local por tipo de archivo (4 espacios)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "python", "php", "c", "cpp", "sh", "bash", "java" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})

-- Opciones de indentación local por tipo de archivo (2 espacios)
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "html",
    "css",
    "scss",
    "javascript",
    "typescript",
    "javascriptreact",
    "typescriptreact",
    "lua",
    "json",
    "yaml",
  },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.expandtab = true
  end,
})

-- Opciones de indentación local por tipo de archivo (2 espacios)
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "typst",
  },
  callback = function()
    vim.opt_local.colorcolumn = "80"
  end,
})

-- Cerrar ventanas de utilidad con 'q'
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "help", "lspinfo", "man", "qf", "checkhealth", "notify" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true, desc = "Cerrar ventana" })
  end,
})
