return {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "nvim-telescope/telescope-ui-select.nvim" },
    keys = {
        { "<leader><space>", "<cmd>Telescope buffers<cr>", desc = "Show open buffers" },
        { "<leader>?", "<cmd>Telescope oldfiles cwd_only=true<cr>", desc = "Find recent files" },
        { "<C-e>", "<cmd>Telescope oldfiles cwd_only=true<cr>", desc = "Find recent files" },
        { "<leader>pf", "<cmd>Telescope find_files<cr>", desc = "Find project files" },
        { "<C-S-N>", "<cmd>Telescope find_files<cr>", desc = "Find project files" },
        { "<leader>ps", "<cmd>Telescope live_grep<cr>", desc = "Search project text" },
        { "<C-S-F>", "<cmd>Telescope live_grep<cr>", desc = "Find project files" },
        { "<leader>gs", "<cmd>Telescope git_status<cr>", desc = "Display Git status" },
    },
    opts = {
        defaults = { initial_mode = "normal" },
        pickers = {
            find_files = { initial_mode = "insert" },
            live_grep = { initial_mode = "insert", additional_args = { "--fixed-strings" } },
        },
    },
    init = function()
        local original = vim.ui.select

        vim.ui.select = function(...)
            vim.ui.select = original
            require("lazy").load({ plugins = { "telescope.nvim" } })
            return vim.ui.select(...)
        end
    end,
    config = function(_, opts)
        local telescope = require("telescope")

        opts.extensions = {
            ["ui-select"] = {
                require("telescope.themes").get_dropdown({}),
            },
        }

        telescope.setup(opts)
        telescope.load_extension("ui-select")
    end,
}
