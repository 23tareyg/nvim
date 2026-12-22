-- All vim options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.wrap = false

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

vim.opt.clipboard = "unnamedplus"

vim.opt.scrolloff = 999

vim.opt.virtualedit = "block"

vim.opt.termguicolors = true

vim.opt.signcolumn = "yes"

-- Keymaps
vim.g.mapleader = " "

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Open diagnostic message" })
vim.keymap.set("n", "<leader>bb", vim.cmd.Ex, { desc = "Opens current file directory" })

