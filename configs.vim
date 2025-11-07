
local vim = vim
local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug('vim-airline/vim-airline-themes')
Plug('vim-airline/vim-airline')

vim.call('plug#end')

let g:airline_theme = 'bubblegum'

