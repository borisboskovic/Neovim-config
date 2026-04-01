return {
--    specs = 'mbbill/undotree',
    specs = {
        'mbbill/undotree',
        config = function()
            vim.keymap.set('n', '<leader>u', function()
                vim.cmd.UndotreeToggle()
                vim.cmd.UndotreeFocus()
            end)
        end
    },
    setup = function()
    end
}
