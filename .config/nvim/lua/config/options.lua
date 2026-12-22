-- Leader keys (must be set before plugins load)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

opt.cursorline = true
opt.clipboard = "unnamedplus"

-- Indenting
opt.expandtab = true
opt.shiftwidth = 2
opt.smartindent = true
opt.tabstop = 2
opt.softtabstop = 2

opt.ignorecase = true
opt.smartcase = true
opt.mouse = "a"

-- Numbers
opt.number = true
opt.relativenumber = true

-- disable nvim intro
opt.shortmess:append "sI"

opt.splitbelow = true
opt.splitright = true
opt.termguicolors = true
opt.scrolloff = 4
opt.sidescrolloff = 4
opt.signcolumn = "yes"
opt.foldenable = true
opt.foldcolumn = "0"
opt.foldlevelstart = 99
opt.foldlevel = 99
opt.showmode = false
opt.fillchars = { eob = " " }
opt.wrap = false
opt.timeoutlen = 500
opt.swapfile = false
opt.ruler = false
