return {
    "LintaoAmons/bookmarks.nvim",
    dependencies = {
        { "kkharji/sqlite.lua" },
        { "nvim-telescope/telescope.nvim" },
    },
    keys = {
        { "<M-2>", "<cmd>BookmarksTree<cr>", desc = "Open Bookmarks Tree" },
        { "mm", "<cmd>BookmarksMark<cr>", desc = "Mark current line into active BookmarkList" },
        { "mo", "<cmd>BookmarksGoto<cr>", desc = "Go to bookmark at current active BookmarkList" },
        { "<F23>", "<cmd>BookmarksGoto<cr>", desc = "Go to bookmark at current active BookmarkList" },
    },
    config = function()
        require("bookmarks").setup({
            picker = { picker_backend = "telescope" },
            signs = {
                mark = { icon = "󰃁", color = "gold", line_bg = "" },
            },
        })
    end,
}
