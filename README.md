# dotfiles — Hyprland + Noctalia + Catppuccin Mocha

Hyprland (config em Lua, v0.57) com a shell **Noctalia** cuidando de barra, launcher, notificações, lock, wallpaper, polkit, OSDs e control center.
Tema **Catppuccin Mocha** (esquema `builtin Catppuccin`, modo dark, escolhido no Noctalia).
As keybinds espelham as do niri (`~/.config/niri/cfg/keybinds.kdl`), adaptadas ao layout dwindle.

> A versão **sem shell** (waybar, wofi, mako, hyprlock, hypridle, hyprpaper) está na branch `no-shell`.
> Alterne entre as duas com `./switch.sh noctalia` ou `./switch.sh no-shell`.

## Instalação

```sh
./install.sh              # pacotes + symlinks
./install.sh --packages   # só pacotes (pacman, packages.txt; aur.txt via yay) — precisa de terminal para o sudo
./install.sh --link       # só symlinks
```

O `--link` cria symlinks de `config/*` em `~/.config` (o que existia vira `<nome>.bak.<timestamp>`) e aplica tema/ícones/cursor via `gsettings`.
O pacote `noctalia` precisa estar instalado (não está em `packages.txt`).
Depois de instalar, saia da sessão e entre de novo (o autostart só roda no início do Hyprland).

## Estrutura

| Caminho | Conteúdo |
|---|---|
| `config/hypr/hyprland.lua` | Config principal do Hyprland |
| `config/noctalia/config.toml` | Config do Noctalia (polkit, calendário via khal). O resto fica em `settings.toml`, gerenciado pelo próprio Noctalia |
| `config/alacritty/` | Terminal (JetBrainsMono Nerd Font 12, opacidade 0.92). As cores vêm de `themes/noctalia.toml` (gerado) |
| `config/gtk-3.0`, `gtk-4.0` | Tema `catppuccin-mocha-mauve-standard+default`, ícones Papirus-Dark, cursor Catppuccin Mocha |
| `config/qt6ct/` | Paleta Mocha para apps Qt |
| `switch.sh` | Alterna entre as branches `master` (Noctalia) e `no-shell` |

Arquivos gerados pelo Noctalia (`hypr/noctalia.lua`, `gtk-*/noctalia*.css`, `alacritty/themes/`, `qt6ct/colors/noctalia.conf`) estão no `.gitignore`.
O Noctalia atualiza as cores do Hyprland carregando `noctalia.lua` no fim do `hyprland.lua` (protegido por `pcall`, então não quebra se o arquivo ainda não existir).

## Configurações do Hyprland

- **Layout**: `dwindle` (padrão). `force_split = 2`: janelas novas abrem à direita/embaixo e a primeira (esquerda) fica intacta. `preserve_split = true`.
- **Aparência**: gaps 5/12, borda 2px em degradê mauve → blue (o Noctalia sobrescreve com a cor primária do tema), rounding 10, blur (size 5, 2 passes), sombra crust, opacidade inativa 0.95.
- **Entrada**: teclado `br,us` (`Alt+Shift` alterna), numlock ligado, mouse sem aceleração (`flat`), `follow_mouse = 1`, touchpad com rolagem natural e tap-to-click, gesto de 3 dedos para workspaces.
- **Workspaces**: `workspace_back_and_forth` ligado.
- **Autostart**: `noctalia` e `nm-applet`.
- **Variáveis de ambiente**: cursor `catppuccin-mocha-dark-cursors` (24), `QT_QPA_PLATFORMTHEME=qt6ct`, `GTK_THEME` Mocha.
- **Regras de janela**: ignora pedidos de maximizar, corrige drags do XWayland, pavucontrol abre flutuante.

### Paleta usada

base `#1e1e2e` · mantle `#181825` · crust `#11111b` · text `#cdd6f4` · surface0 `#313244` · overlay0 `#6c7086` · mauve `#cba6f7` · blue `#89b4fa` · lavender `#b4befe`

## Keybinds

`Mod` = `SUPER`.

### Aplicativos e Noctalia

| Tecla | Ação |
|---|---|
| `Mod+T` | Terminal (Alacritty) |
| `Mod+B` | Navegador (Zen) |
| `Mod+E` | Arquivos (Nautilus) |
| `Mod+Shift+E` | Editor (Zed) |
| `Mod+Space` | Launcher do Noctalia |
| `Mod+S` | Control center |
| `Mod+Shift+S` | Configurações do Noctalia |
| `Mod+Shift+Return` | Seletor de wallpaper |
| `Mod+Alt+L` | Bloquear tela |
| `Mod+Shift+Q` | Menu de sessão |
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

### Capturas de tela (Noctalia)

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

Volume, microfone, brilho e mídia chamam `noctalia msg ...` (com OSD). Funcionam com a tela bloqueada.

## Diferenças em relação ao niri

- Layout dwindle em vez de colunas: não existem `Mod+,`, `Mod+.`, `Mod+[`, `Mod+Home/End` nem `Mod+Ctrl+F`.
- `Mod+R`, `Mod+Shift+R`, `Mod+F` e `Mod+-/=` foram reaproveitados para ações do dwindle.
- Sem equivalente: overview (`Mod+O`) e o overlay de atalhos.
