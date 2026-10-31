# dotfiles — Hyprland + Catppuccin Mocha

Configuração do Hyprland (formato Lua, v0.57) com tema **Catppuccin Mocha** em todo o desktop.
As keybinds espelham as do niri (`~/.config/niri/cfg/keybinds.kdl`), adaptadas ao layout dwindle.

## Instalação

Funciona em **Arch** (e derivados, como CachyOS) e em **Fedora**. O `install.sh` detecta a distro por `/etc/os-release`.

```sh
./install.sh              # pacotes + symlinks
./install.sh --packages   # só pacotes (precisa de terminal para o sudo)
./install.sh --link       # só symlinks
DRY_RUN=1 ./install.sh --packages   # só mostra os comandos
```

| | Arch | Fedora |
|---|---|---|
| Pacotes | `packages/arch.txt` (pacman) + `packages/aur.txt` (yay) | `packages/fedora.txt` (dnf) |
| Hyprland | repositório oficial | COPR `lionheartp/Hyprland` (`packages/fedora-copr.txt`), pois a config Lua exige Hyprland ≥ 0.55 |
| Fonte Nerd, tema GTK e cursor | `ttf-jetbrains-mono-nerd` + AUR | baixados dos releases do GitHub para `~/.local/share` |

O `--link` cria symlinks de `config/*` em `~/.config` (o que existia vira `<nome>.bak.<timestamp>`), de `bin/*` em `~/.local/bin`, e aplica tema/ícones/cursor via `gsettings`.
Depois de instalar, saia da sessão e entre de novo (o autostart só roda no início do Hyprland).

## Estrutura

| Caminho | Conteúdo |
|---|---|
| `config/hypr/hyprland.lua` | Config principal do Hyprland |
| `config/hypr/hyprpaper.conf` | Wallpaper (`wallpapers/mocha.png`) |
| `config/hypr/hypridle.conf` | Bloqueia em 5 min, desliga a tela em 5,5 min |
| `config/hypr/hyprlock.conf` | Tela de bloqueio Mocha (relógio, data, campo de senha) |
| `config/waybar/` | Barra no topo: workspaces, janela, relógio, mídia, áudio, rede, bluetooth, CPU, RAM, bateria, tray |
| `config/wofi/` | Launcher (`drun`) |
| `config/mako/` | Notificações |
| `config/alacritty/` | Terminal (JetBrainsMono Nerd Font 12, opacidade 0.92) |
| `config/gtk-3.0`, `gtk-4.0` | Tema `catppuccin-mocha-mauve-standard+default`, ícones Papirus-Dark, cursor Catppuccin Mocha |
| `config/qt6ct/` | Paleta Mocha para apps Qt |
| `bin/wofi-session`, `bin/wofi-wallpaper` | Menu de sessão e seletor de wallpaper |
| `wallpapers/` | Wallpapers |

## Configurações do Hyprland

- **Layout**: `dwindle` (padrão). `force_split = 2`: janelas novas abrem à direita/embaixo e a primeira (esquerda) fica intacta. `preserve_split = true`.
- **Aparência**: gaps 5/12, borda 2px em degradê mauve → blue (inativa: surface0), rounding 10, blur (size 5, 2 passes), sombra crust, opacidade inativa 0.95, fundo `#1e1e2e`, sem logo/wallpaper padrão.
- **Animações**: curvas e springs do exemplo padrão do Hyprland.
- **Entrada**: teclado `br,us` (`Alt+Shift` alterna), numlock ligado, mouse sem aceleração (`flat`), `follow_mouse = 1`, touchpad com rolagem natural e tap-to-click, gesto de 3 dedos para workspaces.
- **Workspaces**: `workspace_back_and_forth` ligado (repetir o atalho volta ao workspace anterior).
- **Autostart**: hyprpolkitagent, hyprpaper, waybar, mako, hypridle, nm-applet, histórico do clipboard (`wl-paste` → `cliphist`).
- **Variáveis de ambiente**: cursor `catppuccin-mocha-dark-cursors` (24), `QT_QPA_PLATFORMTHEME=qt6ct`, `GTK_THEME` Mocha.
- **Regras de janela**: ignora pedidos de maximizar, corrige drags do XWayland, pavucontrol abre flutuante.

### Paleta usada

base `#1e1e2e` · mantle `#181825` · crust `#11111b` · text `#cdd6f4` · surface0 `#313244` · overlay0 `#6c7086` · mauve `#cba6f7` · blue `#89b4fa` · lavender `#b4befe`

## Keybinds

`Mod` = `SUPER`.

### Aplicativos

| Tecla | Ação |
|---|---|
| `Mod+T` | Terminal (Alacritty) |
| `Mod+B` | Navegador (Zen) |
| `Mod+E` | Arquivos (Nautilus) |
| `Mod+Shift+E` | Editor (Zed) |
| `Mod+Space` | Launcher (wofi; chamar de novo fecha) |
| `Mod+S` | Controle de volume (pavucontrol) |
| `Mod+Ctrl+V` | Histórico do clipboard |
| `Mod+Shift+Return` | Seletor de wallpaper |
| `Mod+Alt+L` | Bloquear tela (hyprlock) |
| `Mod+Shift+Q` | Menu de sessão (bloquear, sair, reiniciar, desligar, suspender) |
| `Mod+Shift+Escape` | Abre a config do Hyprland no `less` (referência dos atalhos) |

### Janelas

| Tecla | Ação |
|---|---|
| `Mod+Q` | Fechar janela |
| `Mod+V` | Alternar flutuante |
| `Mod+F` | Maximizar |
| `Mod+Shift+F` | Tela cheia |
| `Mod+W` | Alternar grupo (abas) |
| `Mod+C` | Centralizar (flutuantes) |
| `Mod+P` | Janela pseudo |
| `Mod+R` | Alternar direção da divisão (`togglesplit`) |
| `Mod+Shift+R` | Trocar lados da divisão (`swapsplit`) |
| `Mod+-` / `Mod+=` | Diminuir / aumentar largura (50 px) |
| `Mod+Shift+-` / `Mod+Shift+=` | Diminuir / aumentar altura (50 px) |
| `Mod+botão esquerdo` (arrastar) | Mover janela |
| `Mod+botão direito` (arrastar) | Redimensionar janela |

### Foco e movimento

| Tecla | Ação |
|---|---|
| `Mod+←↓↑→` ou `Mod+H/J/K/L` | Mover o foco |
| `Mod+Ctrl+←↓↑→` ou `Mod+Ctrl+H/J/K/L` | Mover a janela na direção |
| `Mod+Shift+←↓↑→` | Foco entre monitores |
| `Mod+Shift+Ctrl+←↓↑→` | Mover janela para outro monitor |

### Workspaces

| Tecla | Ação |
|---|---|
| `Mod+1…9` | Ir para o workspace |
| `Mod+Ctrl+1…9` | Mover janela para o workspace |
| `Mod+Tab` | Workspace anterior |
| `Mod+scroll` | Workspace seguinte / anterior |
| `Mod+Ctrl+scroll` | Mover janela para o workspace seguinte / anterior |

### Capturas de tela (salvam em `~/Imagens` e copiam para o clipboard)

| Tecla | Ação |
|---|---|
| `Ctrl+Shift+1` | Região |
| `Ctrl+Shift+2` | Tela inteira |
| `Ctrl+Shift+3` | Janela ativa |

### Sessão

| Tecla | Ação |
|---|---|
| `Ctrl+Alt+Delete` | Sair do Hyprland |
| `Mod+Shift+P` | Desligar monitores |

### Teclas de mídia

Volume (`XF86Audio*`) via `wpctl`, brilho (`XF86MonBrightness*`) via `brightnessctl`, play/pause/próxima/anterior via `playerctl`. Funcionam com a tela bloqueada.

## Diferenças em relação ao niri

- Layout dwindle em vez de colunas: não existem `Mod+,`, `Mod+.`, `Mod+[`, `Mod+Home/End` nem `Mod+Ctrl+F`.
- `Mod+R`, `Mod+Shift+R`, `Mod+F` e `Mod+-/=` foram reaproveitados para ações do dwindle.
- Atalhos do Noctalia foram substituídos por wofi/pavucontrol/hyprlock (launcher, sessão, wallpaper, volume, bloqueio).
- Sem equivalente: overview (`Mod+O`) e o overlay de atalhos.
