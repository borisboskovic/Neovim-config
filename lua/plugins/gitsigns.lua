return {
    specs = { "lewis6991/gitsigns.nvim" },
    setup = function()
        vim.keymap.set("n", "<leader>df", ":Gitsigns preview_hunk<CR>")
        require("gitsigns").setup({})
    end,
}
