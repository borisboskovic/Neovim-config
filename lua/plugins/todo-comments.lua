return {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TodoQuickFix", "TodoLocList", "TodoTelescope", "TodoTrouble" },
    keys = {
        { "<leader>tq", "<cmd>TodoTrouble toggle focus=true<cr>", desc = "Project TODOs in Trouble" },
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
        keywords = {
            NOTE = { icon = "󰍩 ", color = "success" },
            TODO = { icon = "" },
            HACK = { color = "hint" },
            PERF = { color = "perf" },
        },
        colors = { success = "#27B983", perf = "#F6AE2D" },
        -- TODO: This 
    },
}
