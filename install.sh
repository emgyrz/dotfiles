#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Existing files are backed up to *.bak.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Paths relative to the repo root (and to $HOME)
LINKS=(
  .profile
  .bash_profile
  .bashrc
  .Xresources
  .config/nvim
  .config/i3
  .config/i3status-rust
  .config/picom
  .config/rofi
  .config/redshift
  .config/kitty
  .config/jgmenu
  .config/tmux
  .config/fontconfig
  .config/gtk-3.0/settings.ini
)

link() {
  local src="$DOTFILES/$1" dst="$HOME/$1"

  if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
    echo "ok      $dst"
    return
  fi

  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
    echo "backup  $dst"
  fi
  ln -s "$src" "$dst"
  echo "link    $dst -> $src"
}

for p in "${LINKS[@]}"; do
  link "$p"
done
