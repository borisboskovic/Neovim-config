return {

    specs = {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                globalstatus = true,
                icons_enabled = true,
                theme = "auto",
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
                -- disabled_filetypes = { "NvimTree", "" },
            },
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    setup = function()
        require("lualine").setup({
            sections = {
                lualine_a = {
                    {
                        "mode",
                        icon = "",
                        color = function(section)
                            local mode = vim.api.nvim_get_mode().mode
                            if mode == "n" then
                                return { bg = "#61aeee", separator = "#61aeee" }
                            end
                            if mode == "i" then
                                return { bg = "#98C379" }
                            end
                            return nil
                        end,
                        separator = { left = nil, right = "" },
                    },
                },
                lualine_b = {
                    { "branch", icon = "" },
                    "diff",
                },
                lualine_c = {
                    { "filetype", separator = "", icon_only = true, padding = { left = 1, right = 0 } },
                    { "filename", padding = { left = 0 } },
                    "diagnostics",
                },
                lualine_x = { "encoding", "fileformat", "filetype", "lsp_status" },
                lualine_z = {
                    {
                        "location",
                        color = function(section)
                            local mode = vim.api.nvim_get_mode().mode
                            if mode == "n" then
                                return { bg = "#61aeee", separator = "#61aeee" }
                            end
                            if mode == "i" then
                                return { bg = "#98C379" }
                            end
                            return nil
                        end,
                        separator = { left = "", right = nil },
                    },
                },
            },
        })
    end,
}
