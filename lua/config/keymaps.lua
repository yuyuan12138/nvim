-- global setting
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

map('i', 'jk', '<Esc>', { desc = 'Exit insert mode' })

-- telescope setting
local telescope_builtin = require("telescope.builtin")

map("n", "<leader>ff", telescope_builtin.find_files, { desc = 'Telescope find files' })
