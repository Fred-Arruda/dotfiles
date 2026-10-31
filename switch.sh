#!/usr/bin/env bash
# Alterna entre as duas versões do dotfile:
#   ./switch.sh noctalia   -> branch master    (Hyprland + shell Noctalia)
#   ./switch.sh no-shell   -> branch no-shell  (Hyprland puro: waybar, wofi, mako, hyprlock, hypridle, hyprpaper)
# Instala os pacotes da versão escolhida, refaz os symlinks e recarrega o Hyprland.
set -euo pipefail
cd "$(cd "$(dirname "$0")" && pwd)"

case "${1:-}" in
  noctalia) branch=master ;;
  no-shell) branch=no-shell ;;
  *) echo "Uso: $0 {noctalia|no-shell}" >&2; exit 1 ;;
esac

if [[ -n "$(git status --porcelain)" ]]; then
  echo "Há alterações não commitadas; faça commit ou stash antes de trocar." >&2; exit 1
fi

# remove symlinks de ~/.config e ~/.local/bin que apontam para este repositório
for l in ~/.config/* ~/.local/bin/*; do
  [[ -L $l && "$(readlink "$l")" == "$PWD"/* ]] && rm "$l"
done

git checkout "$branch"
./install.sh   # pacotes (pede sudo) + symlinks

# para a shell/barra antiga e inicia a nova
for c in noctalia waybar mako hypridle hyprpaper; do pkill -x "$c" 2>/dev/null || true; done
if [[ $branch == master ]]; then
  setsid noctalia >/dev/null 2>&1 &
else
  for c in hyprpaper waybar mako hypridle; do setsid "$c" >/dev/null 2>&1 & done
fi
hyprctl reload
echo "Dotfile '$1' ativo (branch $branch)."
