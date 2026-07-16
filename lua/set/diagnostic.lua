vim.keymap.set("n", "<F2>", function()
    vim.diagnostic.jump({ count = 1 })
end)

vim.keymap.set("n", "<F14>", function()
    vim.diagnostic.jump({ count = -1 })
end)

vim.diagnostic.config({
    jump = { on_jump = vim.diagnostic.open_float },
    float = { border = "single" },
})
