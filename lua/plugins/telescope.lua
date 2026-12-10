return {
    specs = {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "sharkdp/fd",
            "BurntSushi/ripgrep",
        },
    },
    setup = function()
        require("telescope").setup({
            defaults = { initial_mode = "normal" },
        })

        local telescope = require("telescope.builtin")

        vim.keymap.set("n", "<leader><space>", telescope.buffers, { desc = "Show existing buffers" })
        vim.keymap.set("n", "<leader>?", telescope.oldfiles, { desc = "[?] Find recently opened files" })
    end,
}
