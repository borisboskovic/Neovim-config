return {
    specs = {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim", "BurntSushi/ripgrep" },
    },
    setup = function()
        require("todo-comments").setup({
            keywords = {
                NOTE = { icon = "󰍩 ", color = "success" },
                TODO = { icon = "" },
                HACK = { color = "hint" },
                PERF = { color = "perf" },
            },
            colors = { success = "#27B983", perf = "#F6AE2D" },
        })
    end,
}

-- TODO: An example of a TODO comment
-- PERF: An example of a PERF comment
-- HACK: An example of a HACK comment
-- NOTE: An example of a NOTE comment
-- FIX: An example of a FIX comment
-- WARNING: An example of a WARNING comment
