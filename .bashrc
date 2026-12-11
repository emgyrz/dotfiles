# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ga.="git add . && git status"
alias gmn="git merge --no-commit --no-ff"
alias ls="ls -GFh"
alias nn="npm run"

unalias gcm 2>/dev/null
gcm() { git commit -m "$*"; }

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

command -v starship >/dev/null && eval "$(starship init bash)"

