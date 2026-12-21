return {
    "mbbill/undotree",
    cmd = { "UndotreeToggle", "UndotreeShow", "UndotreeHide", "UndotreeFocus", "UndotreePersistUndo" },
    keys = {
        { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Toggle undo tree" },
    },
    config = function()
        vim.g.undotree_SetFocusWhenToggle = 1
        if vim.fn.has("win32") == 1 and vim.env.ProgramFiles and vim.fn.executable("diff") == 0 then
            local bin = vim.fs.joinpath(vim.env.ProgramFiles, "Git", "usr", "bin")
            if vim.uv.fs_stat(vim.fs.joinpath(bin, "diff.exe")) then
                vim.env.PATH = vim.env.PATH .. ";" .. bin
            end
        end
    end,
}
