local M = {}
local notify = vim.notify or function(msg) print(msg) end

function M.toggle_wrap()
  vim.opt.wrap = not vim.opt.wrap:get()
  local status = vim.opt.wrap:get() and "activado" or "desactivado"
  vim.notify("Wrap " .. status, vim.log.levels.INFO, { title = "Toggle Wrap" })
end

function M.toggle_autoformat()
  vim.g.disable_autoformat = not vim.g.disable_autoformat
  local status = vim.g.disable_autoformat and "desactivado" or "activado"
  vim.notify("Autoformateo global " .. status, vim.log.levels.INFO, { title = "Toggle Autoformat" })
end

function M.toggle_autoformat_buffer()
  vim.b.disable_autoformat = not vim.b.disable_autoformat
  local status = vim.b.disable_autoformat and "desactivado" or "activado"
  vim.notify("Autoformateo en buffer " .. status, vim.log.levels.INFO, { title = "Toggle Autoformat" })
end

return M
