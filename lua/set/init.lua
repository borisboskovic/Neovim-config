local options = {
    clipboard = "unnamedplus",
    number = true,
    relativenumber = true,

    tabstop = 4,
    softtabstop = 4,
    shiftwidth = 4,
    expandtab = true,
    smartindent = true,

    wrap = false,

    swapfile = false,
    backup = false,
    undodir = os.getenv("HOME") .. "/.nvim/undodir",
    undofile = true,
}

for option, value in pairs(options) do
    vim.opt[option] = value
end

vim.diagnostic.config({
    jump = { on_jump = vim.diagnostic.open_float },
    float = { border = "single" },
})
