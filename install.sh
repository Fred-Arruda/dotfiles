#!/usr/bin/env bash
# Uso: ./install.sh [--packages] [--link]   (sem argumentos faz os dois)
# Suporta Arch (pacman/yay) e Fedora (dnf). DRY_RUN=1 só mostra os comandos de instalação.
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"
DO_PKG=0; DO_LINK=0
[[ $# -eq 0 ]] && DO_PKG=1 && DO_LINK=1
for a in "$@"; do case $a in --packages) DO_PKG=1;; --link) DO_LINK=1;; *) echo "opção desconhecida: $a" >&2; exit 1;; esac; done

run() { if [[ -n ${DRY_RUN:-} ]]; then echo "+ $*"; if [[ -p /dev/stdin ]]; then cat >/dev/null; fi; else "$@"; fi; }
list() { grep -vE '^\s*(#|$)' "$1"; }   # lê um arquivo de pacotes ignorando comentários

detect_distro() {
  local id="" like=""
  local f=${OS_RELEASE:-/etc/os-release}
  if [[ -r $f ]]; then . "$f"; id=${ID:-}; like=${ID_LIKE:-}; fi
  case " $id $like " in
    *" arch "*)                  echo arch ;;
    *" fedora "*|*" rhel "*)     echo fedora ;;
    *) echo "unknown" ;;
  esac
}

install_arch() {
  list "$DOT/packages/arch.txt" | run sudo pacman -S --needed -
  if [[ -s "$DOT/packages/aur.txt" ]]; then
    list "$DOT/packages/aur.txt" | xargs -r $( [[ -n ${DRY_RUN:-} ]] && echo echo + ) yay -S --needed --noconfirm
  fi
}

# baixa um arquivo para um diretório temporário novo e vazio (conteúdo não confiável)
fetch() { # url dest_file
  run curl -fsSL --max-time 120 -o "$2" "$1"
}

install_fedora_extras() {
  # Fontes, tema GTK e cursor Catppuccin não existem nos repositórios do Fedora: instala em ~/.local
  local tmp; tmp=$(mktemp -d)

  if ! fc-list 2>/dev/null | grep -qi "JetBrainsMono Nerd"; then
    echo ">> JetBrainsMono Nerd Font"
    mkdir -p ~/.local/share/fonts/JetBrainsMonoNerd
    fetch "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" "$tmp/font.tar.xz"
    [[ -n ${DRY_RUN:-} ]] || { tar -xJf "$tmp/font.tar.xz" -C ~/.local/share/fonts/JetBrainsMonoNerd && fc-cache -f; }
  fi

  if [[ ! -d ~/.local/share/themes/catppuccin-mocha-mauve-standard+default ]]; then
    echo ">> Tema GTK Catppuccin Mocha (mauve)"
    mkdir -p ~/.local/share/themes
    fetch "https://github.com/catppuccin/gtk/releases/download/v1.0.3/catppuccin-mocha-mauve-standard+default.zip" "$tmp/gtk.zip"
    [[ -n ${DRY_RUN:-} ]] || unzip -q -o "$tmp/gtk.zip" -d ~/.local/share/themes
  fi

  if [[ ! -d ~/.local/share/icons/catppuccin-mocha-dark-cursors ]]; then
    echo ">> Cursor Catppuccin Mocha"
    mkdir -p ~/.local/share/icons
    fetch "https://github.com/catppuccin/cursors/releases/latest/download/catppuccin-mocha-dark-cursors.zip" "$tmp/cursors.zip"
    [[ -n ${DRY_RUN:-} ]] || unzip -q -o "$tmp/cursors.zip" -d ~/.local/share/icons
  fi
  rm -rf "$tmp"
}

install_fedora() {
  [[ -n ${DRY_RUN:-} ]] || command -v dnf >/dev/null || { echo "dnf não encontrado" >&2; exit 1; }
  while read -r copr; do run sudo dnf -y copr enable "$copr"; done < <(list "$DOT/packages/fedora-copr.txt")
  # strict=0: não aborta se algum pacote não existir nessa versão do Fedora (conferimos depois)
  list "$DOT/packages/fedora.txt" | xargs -r $( [[ -n ${DRY_RUN:-} ]] && echo echo + ) sudo dnf -y install --setopt=strict=0

  install_fedora_extras

  if [[ -z ${DRY_RUN:-} ]]; then
    local missing=()
    while read -r p; do rpm -q "$p" >/dev/null 2>&1 || missing+=("$p"); done < <(list "$DOT/packages/fedora.txt")
    ((${#missing[@]})) && echo "AVISO: não instalados: ${missing[*]}" >&2
  fi
}

if (( DO_PKG )); then
  case "$(detect_distro)" in
    arch)   install_arch ;;
    fedora) install_fedora ;;
    *) echo "Distro não suportada (só Arch e Fedora). Instale os pacotes de packages/ manualmente." >&2; exit 1 ;;
  esac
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
