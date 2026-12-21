return {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader><space>", "<cmd>Telescope buffers<cr>", desc = "Show open buffers" },
        { "<leader>?", "<cmd>Telescope oldfiles<cr>", desc = "Find recent files" },
        { "<leader>pf", "<cmd>Telescope find_files<cr>", desc = "Find project files" },
        { "<leader>ps", "<cmd>Telescope live_grep<cr>", desc = "Search project text" },
    },
    opts = {
        defaults = { initial_mode = "normal" },
        pickers = {
            find_files = { initial_mode = "insert" },
            live_grep = { initial_mode = "insert" },
        },
    },
}
