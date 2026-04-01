local theme_repo = 'navarasu/onedark.nvim'
local theme_name = string.match(theme_repo, '.*/([^.]+)')

return {
    specs = {
        theme_repo,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme(theme_name)
        end,
    },
}
