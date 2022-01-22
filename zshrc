# enable Completion
autoload -Uz compinit
compinit

setopt COMPLETE_IN_WORD
setopt NOBGNICE
setopt APPEND_HISTORY

# No Mailcheck
MAILCHECK=0

autoload colors
colors
PROMPT="%{${fg[green]}%}[%n@%m] %(!.#.$) %{${reset_color}%}"
PROMPT2="%{${fg[green]}%}%_> %{${reset_color}%}"
SPROMPT="%{${fg[red]}%}correct: %R -> %r [nyae]? %{${reset_color}%}"
RPROMPT="%{${fg[green]}%}[%~]%{${reset_color}%}"

case "${TERM}" in
screen*|ansi*)
        preexec()
        {
                echo -ne "\ek${1%% 2%% *}\e\\"
        }
        precmd()
        {
                echo -ne "\ek$(basename $SHELL) command > \e\\"
        }
        ;;
esac

setopt correct
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}

# check duplication
setopt hist_ignore_dups
# share history 
#setopt share_history

setopt auto_pushd
setopt pushd_ignore_dups
setopt print_eight_bit
WORDCHARS='*?_-.[]~=&;!#$%^(){}<>'
setopt hist_ignore_space

# alias
case "${OSTYPE}" in
linux*)
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias vi='vim'
alias ll='ls -lat'
alias h='history 25'
alias j='jobs -l'
;;
darwin*)
alias ls="ls -G"
alias ll="ls -ltG"
alias la="ls -latG"
alias rm="rm -i"
;;
esac

if [ -z $ZDOTDIR ]; then
  export ZDOTDIR=$HOME
fi

# history
HISTFILE=$ZDOTDIR/.zhistory
HISTSIZE=10000
SAVEHIST=10000

eval "$(anyenv init -)"
