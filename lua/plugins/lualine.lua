return {
    specs = {
        'nvim-lualine/lualine.nvim',
        opts = {
            options = {
                icons_enabled = true,
                theme = 'auto',
                component_separators = { left = '', right = '' },
                section_separators = { left = '', right = '' },
                disabled_filetypes = { 'NvimTree', '' },
            },
        },
        dependencies = { 'nvim-tree/nvim-web-devicons' },
    },
    setup = function()
        require('lualine').setup()
    end
}
