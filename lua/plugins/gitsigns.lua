return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        on_attach = function(buf)
            local gs = require("gitsigns")
            local function map(keys, action, desc)
                vim.keymap.set("n", keys, action, { buffer = buf, desc = desc })
            end

            map("]h", function()
                gs.nav_hunk("next")
            end, "Next Git hunk")
            map("[h", function()
                gs.nav_hunk("prev")
            end, "Previous Git hunk")
            map("<leader>df", gs.preview_hunk, "Preview Git hunk")
            map("<leader>hs", gs.stage_hunk, "Stage or unstage Git hunk")
        end,
    },
}
