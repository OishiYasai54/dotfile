# 複数ターミナル間で履歴共有、重複コマンド削除、頭にスペースの履歴は保存しない
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS EXTENDED_HISTORY

# Gitブランチ情報を表示: user@host:path (branch)
HISTSIZE=50000
SAVEHIST=50000

# バージョン管理ツール (anyenv, asdf など)
command -v anyenv >/dev/null && eval "$(anyenv init -)"
[ -f /opt/homebrew/opt/asdf/libexec/asdf.sh ] && . /opt/homebrew/opt/asdf/libexec/asdf.sh

# Homebrew (macOS)
[[ -f /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# 補完機能を有効化
autoload -Uz compinit
compinit -u

# 補完メニューを矢印キーで選択できるようにする
zstyle ':completion:*' menu select
# 補完候補を詰めて表示
setopt LIST_PACKED
# 大文字小文字を区別せずに補完
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin:/usr/local/go/bin
export PATH="./vendor/bin:./node_modules/.bin:$PATH"

setopt PROMPT_SUBST
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' stagedstr "+"
zstyle ':vcs_info:git:*' unstagedstr "*"
zstyle ':vcs_info:git:*' formats '(%b%u%c)'
zstyle ':vcs_info:git:*' actionformats '(%b|%a%u%c)'
PROMPT='%(?..%F{red}%? ↵%f )%F{green}%n@%m%f %# '
# 右プロンプト: パス、Git情報を表示
RPROMPT='%F{cyan}%B%~%b%f %F{yellow}${vcs_info_msg_0_}%f'
setopt TRANSIENT_RPROMPT

alias c='composer'
alias cu='composer update'
alias ci='composer install'

alias gr='go run'
alias gt='go test ./...'
alias gb='go build'

alias n='npm'
alias ni='npm install'
alias nd='npm run dev'

alias ls='ls -GF'
alias la='ls -ah'
