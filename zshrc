# ========== Completion ==========
# compinit: コマンド補完機能を初期化
autoload -Uz compinit && compinit

# ========== History ==========
# 複数ターミナル間で履歴共有、重複コマンド削除、頭にスペースの履歴は保存しない
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS EXTENDED_HISTORY

# ディレクトリ移動とナビゲーション
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS AUTO_MENU AUTO_LIST COMPLETE_IN_WORD CORRECT EXTENDED_GLOB INTERACTIVE_COMMENTS

HI========== Prompt with Git info ==========
# Gitブランチ情報を表示: user@host:path (branch)
HISTSIZE=50000
SAVEHIST=50000

# Prompt with Git info
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats ' (%b)'
se========== Aliases ==========
# Navigation
alias ll='ls -la' la='ls -la' ..='cd ..' ...='cd ../..'

# Safety: confirm before dangerous operations
alias rm='rm -i' cp='cp -i' mv='mv -i'

# Git shortcuts
alias g='git' gst='git status' gco='git checkout' gcm='git commit -m'
alias gp='git push' gl='git pull' gd='git diff' ga='git add'
alias glog='git log --oneline --graph'

# ========== OS-specific ==========
# macOS or Linux 固有の設定
case "${OSTYPE}" in
    darwin*)  alias ls='ls -G' o='open' ;;  # macOS: colorize ls, open shortcut
    linux*)   alias ls='ls --color=auto' ;;
esac

# ========== Completion styles ==========
# 補完時に大文字小文字を区別しない
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
# ファイルタイプに応じた色付け
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
# 複数候補はメニューで選択可能にする
zstyle ':completion:*' menu select

# ========== Environment variables ==========
export EDITOR=vim
export LESS='-R'                    # lessで色を表示
export LANG=ja_JP.UTF-8

# ========== External tools initialization ==========
# バージョン管理ツール (anyenv, asdf など)
command -v anyenv >/dev/null && eval "$(anyenv init -)"
[ -f /opt/homebrew/opt/asdf/libexec/asdf.sh ] && . /opt/homebrew/opt/asdf/libexec/asdf.sh

# Homebrew (macOS)
[[ -f /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# ローカル設定（.gitignoreで除外推奨）
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# ========== Development tools ==========
# Java (OpenJDK 17)
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"

# Android SDK
bindkey -e
bindkey "^[[A" history-search-backward
bindkey "^[[B" history-search-forward

# External tools
command -v anyenv >/dev/null && eval "$(anyenv init -)"
[[ -f /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
[ -f /opt/homebrew/opt/asdf/libexec/asdf.sh ] && . /opt/homebrew/opt/asdf/libexec/asdf.sh

export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
export ANDROID_HOME=~/Library/Android/sdk
export PATH=$ANDROID_HOME/platform-tools:$PATH:/opt/homebrew/bin:$PATH
