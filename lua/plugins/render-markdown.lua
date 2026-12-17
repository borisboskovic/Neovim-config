return {
    specs = {
        "MeanderingProgrammer/render-markdown.nvim",
    },
    setup = function()
        require("render-markdown").setup({
            heading = { enabled = true, icons = {} },
            paragraph = { enabled = false },
        })
    end,
}
