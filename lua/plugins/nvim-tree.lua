return {
    specs = {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            vim.g.loaded_netrw = 1
            vim.g.loaded_netrwPlugin = 1
            vim.keymap.set("n", "<leader>pv", ":NvimTreeFindFileToggle<CR>")
        end,
    },
    setup = function()
        require("nvim-tree").setup({
            view = {
                number = true,
                relativenumber = true,
                width = 40,
            },
            renderer = {
                highlight_git = true,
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
