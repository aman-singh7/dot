#!/usr/bin/env bash
# Symlink dotfiles from this repo into $HOME. Existing files are backed up.
set -euo pipefail

DOT="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d%H%M%S)"

link() {
  local src="$DOT/$1" dst="$HOME/$1"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mkdir -p "$BACKUP/$(dirname "$1")"
    mv "$dst" "$BACKUP/$1"
    echo "backed up $dst -> $BACKUP/$1"
  fi
  ln -sfn "$src" "$dst"
  echo "linked $dst -> $src"
}

link .zshrc
link .gitconfig
link .aliases.sh
for dir in "$DOT"/.config/*/; do
  link ".config/$(basename "$dir")"
done
