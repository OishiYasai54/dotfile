set number              " 行番号表示（エラー箇所の特定）
set relativenumber      " 移動効率化
set termguicolors       " 視認性の向上
set expandtab           " スペース管理
set tabstop=4
set shiftwidth=4
filetype plugin indent on

nnoremap <C-p> :find * " 標準機能でのファイル検索（疎結合なプロジェクト構成向け）
set path+=$PWD/**

let mapleader = "\<Space>"
nnoremap <leader>gd <C-]>
