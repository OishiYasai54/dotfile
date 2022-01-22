set encoding=utf-8
set fileformat=unix
set fenc=utf-8
set termencoding=utf-8
set fileencodings=utf-8

"=======================
"NeoBundle setting START.
"=======================
set nocompatible               " be iMproved
filetype off

if has('vim_starting')
  set runtimepath+=~/.vim/bundle/neobundle.vim
endif
  
call neobundle#begin(expand('~/.vim/bundle/'))
NeoBundle 'Shougo/neobundle.vim'
" originalrepos on github
NeoBundle 'mattn/emmet-vim'
NeoBundle 'Shougo/vimproc'
NeoBundle 'VimClojure'
NeoBundle 'Shougo/neocomplcache'
NeoBundle 'Shougo/neosnippet'
NeoBundle 'jpalardy/vim-slime'
NeoBundle 'scrooloose/syntastic'
NeoBundle 'Shougo/neosnippet-snippets'
NeoBundle 'ruby-matchit'
NeoBundle 'tomasr/molokai'
NeoBundle 'tpope/vim-endwise'
NeoBundle 'Shougo/neocomplcache'
NeoBundle 'supermomonga/neocomplete-rsense.vim', {
      \ 'depends': ['Shougo/neocomplete.vim', 'marcus/rsense'],
      \ }
""NeoBundle 'https://bitbucket.org/kovisoft/slimv'
call neobundle#end()

" Neosnippet setting
" Plugin key-mappings.
imap <C-k>     <Plug>(neosnippet_expand_or_jump)
smap <C-k>     <Plug>(neosnippet_expand_or_jump)
xmap <C-k>     <Plug>(neosnippet_expand_target)


" SuperTab like snippets behavior.
imap <expr><TAB> neosnippet#expandable_or_jumpable() ?
      \ "\<Plug>(neosnippet_expand_or_jump)"
      \: pumvisible() ? "\<C-n>" : "\<TAB>"
smap <expr><TAB> neosnippet#expandable_or_jumpable() ?
      \ "\<Plug>(neosnippet_expand_or_jump)"
      \: "\<TAB>"


" For snippet_complete marker.
if has('conceal')
    set conceallevel=2 concealcursor=i
  endif


" rsence Setting start
NeoBundleLazy 'marcus/rsense', {
\ 'autoload': {
\   'filetypes': 'ruby',
\ },
\ }

let g:rsenseUseOmniFunc = 1
" END

filetype plugin indent on     " required!
filetype indent on
" syntax on
"
" neocomplcahe SETTING Start
"
"" neocomplcache
" Disable AutoComplPop.
let g:acp_enableAtStartup = 0
" Use neocomplcache.
let g:neocomplcache_enable_at_startup = 1
" Use smartcase.
let g:neocomplcache_enable_smart_case = 1
" Set minimum syntax keyword length.
let g:neocomplcache_min_syntax_length = 3
let g:neocomplcache_lock_buffer_name_pattern = '\*ku\*'

" Define dictionary.
let g:neocomplcache_dictionary_filetype_lists = {
    \ 'default' : ''
    \ }

" Plugin key-mappings.
inoremap <expr><C-g>     neocomplcache#undo_completion()
inoremap <expr><C-l>     neocomplcache#complete_common_string()

" Recommended key-mappings.
" <CR>: close popup and save indent.
inoremap <silent> <CR> <C-r>=<SID>my_cr_function()<CR>
function! s:my_cr_function()
  return neocomplcache#smart_close_popup() . "\<CR>"
endfunction
" <TAB>: completion.
inoremap <expr><TAB>  pumvisible() ? "\<C-n>" : "\<TAB>"
" <C-h>, <BS>: close popup and delete backword char.
inoremap <expr><C-h> neocomplcache#smart_close_popup()."\<C-h>"
inoremap <expr><BS> neocomplcache#smart_close_popup()."\<C-h>"
inoremap <expr><C-y>  neocomplcache#close_popup()
inoremap <expr><C-e>  neocomplcache#cancel_popup()
"
" END
"

filetype plugin indent on     " required!
filetype indent on

"syntax on
"colorscheme desert
"=====================
"Neobundle setting END.
"=====================

set title
set clipboard+=unnamed
set clipboard=unnamed
set nocompatible
set listchars=eol:$,tab:>\ ,extends:<
set showmatch
set smartcase
set tabstop=2
set nowrapscan
augroup highlight japanspace
autocmd!
autocmd VimEnter,Colorscheme * highlight DoubleByte term=underline ctermbg=Red guibg=Red
autocmd VimEnter,WinEnter,BufRead * match DoubleByte /　/
augroup END
" Setup THEME
syntax on
"colorscheme jellybeans
"colorscheme moria
"colorscheme desert
colorscheme molokai
set nohlsearch
set cursorline
" Like Black screen
"highlight Normal ctermbg=none ctermfg=gray
"highlight StatusLine term=none cterm=none ctermfg=whatever ctermbg=whateve
"highlight StatusLine term=none cterm=none ctermfg=black ctermbg=grey
highlight Normal ctermbg=black ctermfg=grey
highlight StatusLine term=none cterm=none ctermfg=grey ctermbg=none
highlight CursorLine term=none cterm=none ctermfg=none ctermbg=darkblue
hi Comment ctermfg=gray

set number
autocmd FileType * setlocal formatoptions-=ro
set formatoptions-=ro
set fileformats=unix,dos,mac
set backspace=start,eol,indent
set whichwrap=b,s
set incsearch
set wildmenu wildmode=list:full
"set fileencodings=iso-2022-jp,cp932,sjis,euc-jp,utf-8

set shiftwidth=2
set expandtab
if has("autocmd")
autocmd BufReadPost *
\ if line("'\"") > 0 && line("'\"") <= line("$") |
\   exe "normal g`\"" |
\ endif
endif
autocmd BufNewFile *.rb 0r $HOME/.vim/template/temp.rb

set spelllang=en,cjk
