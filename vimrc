" ========== エンコーディング ==========
" 内部処理と表示で UTF-8 を統一
set encoding=utf-8
set fileformat=unix
set fenc=utf-8
set fileencodings=utf-8,sjis,euc-jp,iso-2022-jp
if !has('nvim')
  set termencoding=utf-8
endif

" ========== 基本設定 ==========
set nocompatible

" ========== 表示設定 ==========
" 行番号を表示（相対行番号も有効で移動距離を表示）
set number relativenumber
set cursorline
set ruler showcmd showmode
set laststatus=2
set wildmenu wildmode=list:longest,full

" ========== 検索設定 ==========
" 入力中に検索開始、大文字が含まれる場合は大文字小文字を区別
set incsearch hlsearch ignorecase smartcase nowrapscan

" ========== インデント設定 ==========
" デフォルト 2 スペース（Python は後述で 4 に変更）
set autoindent smartindent expandtab
set tabstop=2 shiftwidth=2 softtabstop=2 shiftround

" ========== ビジュアル設定 ==========
" 括弧の対応をハイライト、インデントガイド表示
set showmatch matchtime=1
set scrolloff=8 sidescrolloff=8
set wrap linebreak
set list listchars=tab:▸\ ,trail:·,eol:¬,nbsp:_

" ========== ファイル操作 ==========
" バックアップ・スワップ・undo ファイルを ~/.vim 配下に保存
set autoread backup writebackup
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set undofile undodir=~/.vim/undo//

" ========== クリップボード ==========
" システムクリップボードと連携（Linux は unnamedplus、macOS は unnamed）
if has('unnamedplus')
  set clipboard=unnamedplus
else
  set clipboard=unnamed
endif

" ========== ナビゲーション ==========
set backspace=indent,eol,start whichwrap=b,s,h,l,<,>,[,]

" ========== パフォーマンス ==========
set lazyredraw ttyfast synmaxcol=200 updatetime=300

" ========== ウィンドウ分割の方向 ==========
" 水平分割は下に、垂直分割は右に開く
set splitbelow splitright

" バックアップディレクトリを作成
for dir in ['.vim/backup', '.vim/swap', '.vim/undo']
  if !isdirectory(expand('~/' . dir))
    call mkdir(expand('~/' . dir), 'p', 0700)
  endif
endfor

" ファイルタイプ検出と構文ハイライト
filetype plugin indent on
syntax enable

" ========== キーマッピング ==========
" リーダーキーをスペースに設定
let mapleader = "\<space>"
let maplocalleader = "\<space>"

" ========== Insert モード ==========
" jk または kj で Escape（ホームポジションから出ずに済む）
inoremap jk <Esc>
inoremap kj <Esc>

" ========== 検索関連 ==========
" <leader>/ で検索ハイライトを消去
nnoremap <silent> <leader>/ :nohlsearch<CR>

" ========== バッファ操作 ==========
" <leader>bn/bp で次・前のバッファへ移動、<leader>bd で削除
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

" ========== ウィンドウ移動 ==========
" Ctrl+hjkl でウィンドウ間を移動
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" ========== ウィンドウサイズ変更 ==========
" <leader>+/- で高さ、<leader>>/< で幅を変更
nnoremap <silent> <leader>+ :resize +5<CR>
nnoremap <silent> <leader>- :resize -5<CR>
nnoremap <silent> <leader>> :vertical resize +5<CR>
nnoremap <silent> <leader>< :vertical resize -5<CR>

" ========== ファイル操作 ==========
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>x :x<CR>
nnoremap <leader>e :edit<Space>
nnoremap <leader>v :vsplit<Space>
nnoremap <leader>s :split<Space>
nnoremap <leader>rn :set relativenumber!<CR>

" ========== 行の上下移動 ==========
" Alt+j/k で行を上下に移動（選択時も対応）
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
inoremap <A-j> <Esc>:m .+1<CR>==gi
inoremap <A-k> <Esc>:m .-2<CR>==gi
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" ========== ビジュアルモードでのインデント ==========
" インデント後も選択を維持
vnoremap < <gv
vnoremap > >gv

" ========== FZF: ファジーファインダー ==========
" ファイル検索、Git管理ファイル検索、バッファ検索、行検索などに対応
if executable('fzf')
  nnoremap <leader>ff :Files<CR>
  nnoremap <leader>fg :GFiles<CR>
  nnoremap <leader>fb :Buffers<CR>
  nnoremap <leader>fl :Lines<CR>
  nnoremap <leader>fh :History<CR>
  nnoremap <leader>fr :Rg<CR>
endif

" ========== NERDTree: ファイルブラウザ ==========
" <leader>nt で開き閉じ、<leader>nf で現在ファイルを表示
nnoremap <leader>nt :NERDTreeToggle<CR>
nnoremap <leader>nf :NERDTreeFind<CR>
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeIgnore = ['\.git$', '\.DS_Store$', '__pycache__', '\.pyc$']
let g:NERDTreeAutoDeleteBuffer = 1
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" ========== Git Gutter: Git 差分表示 ==========
" 行番号の横に Git の変更状態を表示
let g:gitgutter_enabled = 1
let g:gitgutter_map_keys = 0
let g:gitgutter_highlight_linenrs = 1

" ========== Airline: ステータスライン ==========
" 下部に現在のモード、ファイル名、編集状態などを表示
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'
let g:airline_powerline_fonts = 1
let g:airline_theme = 'molokai'

" ========== IndentLine: インデントガイド ==========
" インデント階層を縦線で可視化
let g:indentLine_enabled = 1
let g:indentLine_char = '│'
let g:indentLine_showFirstIndentLevel = 1
let g:indentLine_fileTypeExclude = ['nerdtree', 'help']

" ========== テーマ ==========
try
  colorscheme molokai
catch /^Vim\%((\a\+)\)\=:E185/
  colorscheme default
endtry

" True Color 対応（対応ターミナルの場合）
if has('termguicolors')
  set termguicolors
endif

" ========== 色設定 ==========
highlight Normal ctermbg=black ctermfg=grey
highlight StatusLine term=none cterm=none ctermfg=grey ctermbg=none
highlight CursorLine term=none cterm=none ctermfg=none ctermbg=darkblue
highlight Comment ctermfg=gray

" ========== 末尾の空白をハイライト ==========
" 保存時に自動削除されるが、視覚的に警告
highlight ExtraWhitespace ctermbg=red guibg=red
match ExtraWhitespace /\s\+$/
autocmd BufWinEnter * match ExtraWhitespace /\s\+$/
autocmd InsertEnter * match ExtraWhitespace /\s\+\%#\@<!$/
autocmd InsertLeave * match ExtraWhitespace /\s\+$/
autocmd BufWinLeave * call clearmatches()

" ========== 自動コマンド ==========
augroup GeneralAutoCommands
  autocmd!
  " 自動コメント挿入を無効化（新行でも # や * が自動で入らない）
  autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o
  " 保存時に末尾の空白を削除
  autocmd BufWritePre * %s/\s\+$//e
  " ファイルを開いた時に最後に編集していた場所に戻る
  autocmd BufReadPost *
    \ if line("'\"") > 1 && line("'\"") <= line("$") |
    \   exe "normal! g'\"" |
    \ endif
  " ファイル保存時に親ディレクトリがなければ自動作成
  autocmd BufWritePre *
    \ if !isdirectory(expand('<afile>:p:h')) |
    \   call mkdir(expand('<afile>:p:h'), 'p') |
    \ endif
augroup END

" ========== ファイルタイプ別のインデント設定 ==========
augroup FileTypeSettings
  autocmd!
  " Ruby, JavaScript, TypeScript, HTML, CSS, YAML: 2 スペース
  autocmd FileType ruby,javascript,typescript,html,css,yaml setlocal tabstop=2 shiftwidth=2 softtabstop=2
  " Python: PEP 8 に従い 4 スペース
  autocmd FileType python setlocal tabstop=4 shiftwidth=4 softtabstop=4
  " Markdown, テキスト, Git コミット: 改行を有効化、スペルチェック有効
  autocmd FileType markdown,text,gitcommit setlocal wrap linebreak spell
augroup END

" ========== ユーティリティ関数 ==========
" 相対行番号と絶対行番号を切り替え
function! NumberToggle()
  if(&relativenumber == 1)
    set norelativenumber
    set number
  else
    set relativenumber
  endif
endfunction

" 末尾の空白を削除（カーソル位置と検索パターンを保持）
function! StripWhitespace()
  let save_cursor = getpos(".")
  let old_query = getreg('/')
  :%s/\s\+$//e
  call setpos('.', save_cursor)
  call setreg('/', old_query)
endfunction

" ========== カスタムコマンド ==========
command! StripWhitespace call StripWhitespace()
command! NumberToggle call NumberToggle()
command! ReloadVimrc source $MYVIMRC
command! EditVimrc edit $MYVIMRC

" ========== スペルチェック ==========
" 英語と日本語（CJK）を対象
set spelllang=en,cjk
" Markdown, テキスト, Git コミットでスペルチェックを有効化
autocmd FileType markdown,text,gitcommit setlocal spell

" ========== UX 設定 ==========
set shortmess+=c
set signcolumn=yes
