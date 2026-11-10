if !isdirectory(expand('~/.local/state/vim'))
  call mkdir(expand('~/.local/state/vim'), 'p')
endif
set viminfofile=~/.local/state/vim/viminfo
let g:netrw_home = expand('~/.local/state/vim')

set background=dark
if has('termguicolors')
  set termguicolors
endif
colorscheme nord

syntax on
filetype plugin indent on
set number
set relativenumber
set clipboard=unnamedplus
