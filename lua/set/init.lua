local options = {
    clipboard = "unnamedplus",
    number = true,
    relativenumber = true,

    tabstop = 4,
    softtabstop = 4,
    shiftwidth = 4,
    expandtab = true,
    smartindent = true,
}

for option, value in pairs(options) do
    vim.opt[option] = value
end
