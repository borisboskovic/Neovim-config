return {
    "kamykn/spelunker.vim",
    init = function()
        -- Check visible words on CursorHold instead of scanning the file on every save.
        vim.g.spelunker_check_type = 2
    end,
}
