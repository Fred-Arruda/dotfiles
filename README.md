# dotfiles — Sway + Noctalia + Catppuccin Mocha (Fedora)

Branch **`sway`**: a mesma configuração da `master` (Hyprland + Noctalia), traduzida para o **Sway** no Fedora Sway.
A shell **Noctalia** cuida de barra, launcher, notificações, lock, wallpaper, polkit, OSDs e control center.
Tema **Catppuccin Mocha** (esquema `builtin Catppuccin`, modo dark, escolhido no Noctalia).

> Outras versões: `master` (Hyprland + Noctalia) e `no-shell` (Hyprland com waybar, wofi, mako…).
> Alterne com `./switch.sh sway`, `./switch.sh noctalia` ou `./switch.sh no-shell`.

## Instalação

```sh
./install.sh              # pacotes + symlinks
./install.sh --packages   # só pacotes (dnf, packages/fedora.txt) + fonte/tema/cursor em ~/.local — precisa de terminal para o sudo
./install.sh --link       # só symlinks
```

O `--link` cria symlinks de `config/*` em `~/.config` (o que existia vira `<nome>.bak.<timestamp>`) e aplica tema/ícones/cursor via `gsettings`.
O pacote `noctalia` precisa estar instalado (não está em `packages/fedora.txt`).
Depois de instalar, saia da sessão e entre de novo (o `environment` e o autostart só valem no início do Sway).

## Estrutura

| Caminho | Conteúdo |
|---|---|
| `config/sway/config` | Config principal do Sway |
| `config/sway/environment` | Variáveis de ambiente (cursor, `QT_QPA_PLATFORMTHEME=qt6ct`, `GTK_THEME`), lidas pelo `start-sway` do Fedora |
| `config/sway/config.d/` | Sobrescreve trechos de `/usr/share/sway/config.d` do Fedora: desliga a swaybar, os atalhos de volume/brilho/mídia e o agente polkit (tudo vem do Noctalia); swayidle bloqueia com o Noctalia |
| `config/noctalia/config.toml` | Config do Noctalia (polkit, calendário via khal) |
| `config/kitty/` | Terminal (tema Catppuccin Mocha) |
| `config/nvim/` | Neovim com [LazyVim](https://www.lazyvim.org) (starter; plugins em `lua/plugins/`, `lazy-lock.json` fixa as versões) |
| `config/gtk-3.0`, `gtk-4.0` | Tema `catppuccin-mocha-mauve-standard+default`, ícones Papirus-Dark, cursor Catppuccin Mocha |
| `config/qt6ct/` | Paleta Mocha para apps Qt |
| `packages/fedora.txt` | Pacotes do dnf |
| `config/hypr/` | Config do Hyprland da `master`, mantida sem alterações |

## Configurações do Sway

- **Aparência**: gaps 5 + 7 (12 na borda da tela, como no Hyprland), borda 2px mauve, sem barras de título, fundo base `#1e1e2e` (o wallpaper é do Noctalia).
- **Entrada**: teclado `br(thinkpad),us` (`Alt+Shift` alterna), numlock ligado, mouse sem aceleração (`flat`), foco segue o mouse, touchpad com rolagem natural e tap-to-click.
- **Workspaces**: `workspace_auto_back_and_forth` ligado.
- **Autostart**: `noctalia` e `nm-applet`.
- **Regras de janela**: pavucontrol, nm-connection-editor, diálogos e progresso do Thunar abrem flutuantes.

## Keybinds

`Mod` = `SUPER`.

### Aplicativos e Noctalia

| Tecla | Ação |
|---|---|
| `Mod+T` | Terminal (kitty) |
| `Mod+B` | Navegador (Zen, ou Firefox se o Zen não estiver instalado) |
| `Mod+E` | Arquivos (Thunar) |
| `Mod+Shift+E` | Editor (Neovim no kitty) |
| `Mod+Space` | Launcher do Noctalia |
| `Mod+S` | Control center |
| `Mod+Shift+S` | Configurações do Noctalia |
| `Mod+Shift+Return` | Seletor de wallpaper |
| `Mod+Alt+L` | Bloquear tela |
| `Mod+Shift+Q` | Menu de sessão |
| `Mod+Shift+Escape` | Abre a config do Sway no `less` |
| `Mod+Shift+C` | Recarregar a config do Sway |

### Janelas

| Tecla | Ação |
|---|---|
| `Mod+Q` | Fechar janela |
| `Mod+V` | Alternar flutuante |
| `Mod+F` / `Mod+Shift+F` | Tela cheia |
| `Mod+W` | Alternar layout em abas |
| `Mod+C` | Centralizar (flutuantes) |
| `Mod+R` | Alternar direção da divisão |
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
| `Ctrl+Alt+Delete` | Sair do Sway |
| `Mod+Shift+P` / `Mod+Shift+O` | Desligar / religar monitores |

### Teclas de mídia

Volume, microfone, brilho e mídia chamam `noctalia msg ...` (com OSD). Funcionam com a tela bloqueada.

## Diferenças em relação ao Hyprland

- Sem blur, sombras e cantos arredondados (o [SwayFX](https://github.com/WillPower3309/swayfx), via COPR `swayfx/swayfx`, adiciona isso).
- Sem layout master/dwindle: as divisões são as do Sway (`default_orientation auto`).
- Sem "maximizar": `Mod+F` e `Mod+Shift+F` fazem tela cheia.
- Grupos viram o layout em abas (`Mod+W`); sem equivalente para `Mod+P` (pseudo) e `Mod+Shift+R` (swapsplit).
- O Sway não religa o monitor com qualquer tecla: use `Mod+Shift+O`.
