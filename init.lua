-- Neovim entry point. Keep startup wiring small; implementation lives in lua/.
require('config.lsp')
require('config.telescope')
require('config.options')
require('config.keymaps')
require('config.commands')

vim.g.mapleader = " "

vim.cmd('filetype plugin indent on')
vim.cmd('syntax enable')
vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.cmd.colorscheme("kanagawa")
