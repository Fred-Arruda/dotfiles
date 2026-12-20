#!/usr/bin/env bash
# Alterna entre as duas versões do dotfile:
#   ./switch.sh noctalia   -> branch master    (Hyprland + shell Noctalia)
#   ./switch.sh no-shell   -> branch no-shell  (Hyprland puro: waybar, wofi, mako, hyprlock, hypridle, hyprpaper)
#   ./switch.sh sway       -> branch sway      (Sway + shell Noctalia, Fedora)
#   ./switch.sh caelestia  -> branch caelestia (Hyprland + shell Caelestia; a branch precisa existir)
# Instala os pacotes da versão escolhida, refaz os symlinks e recarrega o compositor.
set -euo pipefail
cd "$(cd "$(dirname "$0")" && pwd)"

case "${1:-}" in
  noctalia) branch=master ;;
  no-shell) branch=no-shell ;;
  sway) branch=sway ;;
  caelestia) branch=caelestia ;;
  *) echo "Uso: $0 {noctalia|no-shell|sway|caelestia}" >&2; exit 1 ;;
esac

if [[ -n "$(git status --porcelain)" ]]; then
  echo "Há alterações não commitadas; faça commit ou stash antes de trocar." >&2; exit 1
fi

# remove symlinks de ~/.config e ~/.local/bin que apontam para este repositório
for l in ~/.config/* ~/.local/bin/*; do
  [[ -L $l && "$(readlink "$l")" == "$PWD"/* ]] && rm "$l"
done

git rev-parse --verify -q "$branch" >/dev/null || { echo "A branch '$branch' não existe." >&2; exit 1; }
git checkout "$branch"
./install.sh   # pacotes (pede sudo) + symlinks

# para a shell/barra antiga e inicia a nova
for c in noctalia caelestia quickshell qs waybar mako hypridle hyprpaper; do pkill -x "$c" 2>/dev/null || true; done
case "$branch" in
  master|sway) setsid noctalia >/dev/null 2>&1 & ;;
  caelestia) setsid caelestia shell -d >/dev/null 2>&1 & ;;
  *)         for c in hyprpaper waybar mako hypridle; do setsid "$c" >/dev/null 2>&1 & done ;;
esac
if [[ -n ${SWAYSOCK:-} ]]; then swaymsg reload >/dev/null
elif [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then hyprctl reload
fi
echo "Dotfile '$1' ativo (branch $branch)."
