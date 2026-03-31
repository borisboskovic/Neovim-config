require('lazy').setup({

	{
		'nvim-tree/nvim-tree.lua',
		dependencies = {
			'nvim-tree/nvim-web-devicons',
		},
		config = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1
			vim.keymap.set('n', '<leader>pv', ':NvimTreeFindFileToggle<CR>')
		end
	},
})

require('nvim-tree').setup({
	disable_netrw = true,
	hijack_netrw = true,
	view = {
		number = true,
		relativenumber = true,
	},
})
