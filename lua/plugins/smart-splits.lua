return {
		{
				'mrjones2014/smart-splits.nvim',
				event = 'VeryLazy',
				dependencies = {
						'pogyomo/submode.nvim',
				},
				config = function()
						local submode = require 'submode'
						submode.create('WinResize', {
					  mode = 'n',
					  enter = '<C-w>r',
					  leave = { '<Esc>', 'q', '<C-c>' },
					  hook = {
						on_enter = function()
						  vim.notify 'Use { h, j, k, l } or { <Left>, <Down>, <Up>, <Right> } to resize the window'
						end,
						on_leave = function()
						  vim.notify ''
						end,
					  },
		})
end,

}
}
