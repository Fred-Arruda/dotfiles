#!/usr/bin/env bash
# Uso: ./install.sh [--packages] [--link]   (sem argumentos faz os dois)
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"
DO_PKG=0; DO_LINK=0
[[ $# -eq 0 ]] && DO_PKG=1 && DO_LINK=1
for a in "$@"; do case $a in --packages) DO_PKG=1;; --link) DO_LINK=1;; esac; done

if (( DO_PKG )); then
  grep -vE '^\s*(#|$)' "$DOT/packages.txt" | sudo pacman -S --needed -
  grep -vE '^\s*(#|$)' "$DOT/aur.txt" | xargs yay -S --needed --noconfirm
fi

if (( DO_LINK )); then
  mkdir -p ~/.config ~/Imagens
  stamp=$(date +%s)
  for src in "$DOT"/config/*; do
    name=$(basename "$src"); dst=~/.config/$name
    if [[ -L $dst && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then continue; fi
    [[ -e $dst || -L $dst ]] && mv "$dst" "$dst.bak.$stamp" && echo "backup: $dst.bak.$stamp"
    ln -s "$src" "$dst" && echo "link: $dst -> $src"
  done
  mkdir -p ~/.local/bin
  for f in "$DOT"/bin/*; do [[ -e $f ]] || continue; ln -sf "$f" ~/.local/bin/"$(basename "$f")"; done
  if command -v gsettings >/dev/null; then
    gsettings set org.gnome.desktop.interface gtk-theme 'catppuccin-mocha-mauve-standard+default' || true
    gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark' || true
    gsettings set org.gnome.desktop.interface cursor-theme 'catppuccin-mocha-dark-cursors' || true
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' || true
  fi
fi
