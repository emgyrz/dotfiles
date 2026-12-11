# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

HISTSIZE=50000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend checkwinsize globstar autocd

alias ga.="git add . && git status"
alias gmn="git merge --no-commit --no-ff"
alias ls="ls --color=auto -Fh"
alias nn="npm run"

unalias gcm 2>/dev/null
gcm() { git commit -m "$*"; }

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

command -v fzf >/dev/null && eval "$(fzf --bash)"
command -v starship >/dev/null && eval "$(starship init bash)"

[ -f "$HOME/.bashrc.local" ] && . "$HOME/.bashrc.local"

