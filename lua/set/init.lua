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

-- Some terminals send Ctrl+/ as Ctrl+_.
for _, key in ipairs({ "<C-/>", "<C-_>" }) do
    vim.keymap.set("n", key, "gcc", { remap = true, desc = "Toggle line comment" })
    vim.keymap.set("x", key, "gc", { remap = true, desc = "Toggle comments on selected lines" })
end

require("set.diagnostic")
