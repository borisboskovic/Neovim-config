local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        'git',
        'clone',
        '--filter=blob:none',
        'https://github.com/folke/lazy.nvim.git',
        '--branch=stable', -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- Plugin imports
local plugins = {
    require('plugins.nvim-tree'),
    require('plugins.lualine'),
    require('plugins.theme'),
    require('plugins.undotree'),
    require('plugins.treesitter'),
}

local specs = {}
for _, plugin in ipairs(plugins) do
    table.insert(specs, plugin.specs)
end

-- Passing plugins to Lazy
require('lazy').setup(specs)

-- Calling plugin Setup functions
for _, plugin in ipairs(plugins) do
    if plugin.setup then
        plugin.setup()
    end
end
