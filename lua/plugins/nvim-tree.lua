return {
    specs = {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            vim.keymap.set("n", "<leader>pv", ":NvimTreeFindFileToggle<CR>")

            local highlights = {
                NvimTreeFolderIcon = "#61aeee",
                NvimTreeIndentMarker = "#2c3037",
                NvimTreeFolderArrowClosed = "#61aeee",
                NvimTreeFolderArrowOpen = "#61aeee",
            }

            for k, v in pairs(highlights) do
                vim.api.nvim_set_hl(0, k, { fg = v })
            end
        end,
    },
    setup = function()
        require("nvim-tree").setup({
            on_attach = function(bufnr)
                local api = require("nvim-tree.api")
                api.config.mappings.default_on_attach(bufnr)

                vim.keymap.set("n", "<Esc>", function()
                    local wins = vim.api.nvim_list_wins()

                    for _, win in ipairs(wins) do
                        local buf = vim.api.nvim_win_get_buf(win)
                        local buftype = vim.bo[buf].buftype
                        local filetype = vim.bo[buf].filetype

                        if buftype == "" and filetype ~= "NvimTree" then
                            vim.api.nvim_set_current_win(win)
                        end
                    end
                end, {
                    buffer = bufnr,
                    desc = "Return to editor",
                    silent = true,
                })
            end,
            disable_netrw = true,
            view = {
                number = true,
                relativenumber = true,
                width = 40,
            },
            renderer = {
                root_folder_label = false,
                highlight_git = true,
                indent_markers = { enable = true },
                icons = {
                    glyphs = {
                        default = "󰈚",
                        folder = {
                            empty = "",
                            empty_open = "",
                        },
                    },
                },
            },
            filters = {
                git_ignored = false,
            },
            actions = {
                file_popup = {
                    open_win_config = {
                        border = "single",
                    },
                },
            },
        })
    end,
}
