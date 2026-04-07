return {
    specs = {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        dependencies = {
            'nvim-treesitter/nvim-treesitter-textobjects'
        },
    },
    setup = function()
        local treesitter = require('nvim-treesitter')

        treesitter.setup({
            install_dir = vim.fs.joinpath(vim.fn.stdpath('data'), 'site')
        })

        treesitter.install({
            'javascript',
            'typescript',
            'lua',
        })
    end
}
