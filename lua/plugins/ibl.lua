return {
    specs = { "lukas-reineke/indent-blankline.nvim" },
    setup = function()
        require("ibl").setup({
            indent = { char = "▏" },
        })
    end,
}
