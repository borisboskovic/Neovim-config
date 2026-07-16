return {
    specs = {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                icons_enabled = true,
                theme = "auto",
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
                disabled_filetypes = { "NvimTree", "" },
            },
        },
        sections = { lualine_c = { "lsp-status" } },
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    setup = function()
        require("lualine").setup({
            sections = {
                lualine_x = {
                    "lsp_status",
                    "encoding",
                    "fileformat",
                    "filetype",
                },
            },
        })
    end,
}
