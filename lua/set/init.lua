vim.g.mapleader = " "

-- Avoid probing every Windows PATH entry for Linux clipboard utilities.
if vim.fn.has("wsl") == 1 then
    vim.g.clipboard = "win32yank"
end

-- vim.opt.mouse = ""
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.foldlevelstart = 99

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.undodir = vim.fs.joinpath(vim.fn.expand("~"), ".nvim", "undodir")
vim.opt.undofile = true

require("set.diagnostic")
