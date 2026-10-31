-- Hyprland (Lua) — Catppuccin Mocha
-- https://wiki.hypr.land/configuring/

local terminal    = "alacritty"
local fileManager = "nautilus"
local menu        = "pkill wofi || wofi --show drun"

-- Catppuccin Mocha
local C = {
    base = "1e1e2e", mantle = "181825", crust = "11111b",
    text = "cdd6f4", surface0 = "313244", overlay0 = "6c7086",
    mauve = "cba6f7", blue = "89b4fa", lavender = "b4befe",
}

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

---------------
---- ENV ------
---------------
hl.env("XCURSOR_THEME", "catppuccin-mocha-dark-cursors")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-dark-cursors")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "catppuccin-mocha-mauve-standard+default")

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 12,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(" .. C.mauve .. "ee)", "rgba(" .. C.blue .. "ee)" }, angle = 45 },
            inactive_border = "rgba(" .. C.surface0 .. "aa)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,
        active_opacity   = 1.0,
        inactive_opacity = 0.95,
        shadow = {
            enabled      = true,
            range        = 8,
            render_power = 3,
            color        = "rgba(" .. C.crust .. "ee)",
        },
        blur = {
            enabled  = true,
            size     = 5,
            passes   = 2,
            vibrancy = 0.17,
        },
    },

    animations = { enabled = true },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.config({
    dwindle = { preserve_split = true, force_split = 2 },
    binds   = { workspace_back_and_forth = true },
    master  = { new_status = "master" },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        background_color        = "rgb(" .. C.base .. ")",
    },
    input = {
        kb_layout    = "br,us",
        kb_options   = "grp:alt_shift_toggle",
        numlock_by_default = true,
        follow_mouse = 1,
        accel_profile = "flat",
        sensitivity  = 0,
        touchpad = { natural_scroll = true, tap_to_click = true },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---------------------
---- KEYBINDINGS ----
---------------------
-- Espelha ~/.config/niri/cfg/keybinds.kdl, adaptado ao layout dwindle (padrão)
local mainMod = "SUPER"
local M = mainMod .. " + "

-- Aplicativos
hl.bind(M .. "T",                    hl.dsp.exec_cmd(terminal))
hl.bind(M .. "B",                    hl.dsp.exec_cmd("zen-browser"))
hl.bind(M .. "E",                    hl.dsp.exec_cmd(fileManager))
hl.bind(M .. "SHIFT + E",            hl.dsp.exec_cmd("zeditor"))
hl.bind(M .. "SPACE",                hl.dsp.exec_cmd(menu))
hl.bind(M .. "S",                    hl.dsp.exec_cmd("pavucontrol"))
hl.bind(M .. "SHIFT + RETURN",       hl.dsp.exec_cmd("wofi-wallpaper"))
hl.bind(M .. "ALT + L",              hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
hl.bind(M .. "SHIFT + Q",            hl.dsp.exec_cmd("wofi-session"))
hl.bind(M .. "CTRL + V",             hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))

-- Janelas
hl.bind(M .. "Q",                    hl.dsp.window.close())
hl.bind(M .. "V",                    hl.dsp.window.float({ action = "toggle" }))
hl.bind(M .. "SHIFT + F",            hl.dsp.window.fullscreen())
hl.bind(M .. "F",                    hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(M .. "W",                    hl.dsp.group.toggle())
hl.bind(M .. "C",                    hl.dsp.window.center())
hl.bind(M .. "R",                    hl.dsp.layout("togglesplit"))
hl.bind(M .. "SHIFT + R",            hl.dsp.layout("swapsplit"))
hl.bind(M .. "P",                    hl.dsp.window.pseudo())
hl.bind(M .. "MINUS",                hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(M .. "EQUAL",                hl.dsp.window.resize({ x = 50,  y = 0, relative = true }), { repeating = true })
hl.bind(M .. "SHIFT + MINUS",        hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(M .. "SHIFT + EQUAL",        hl.dsp.window.resize({ x = 0, y = 50,  relative = true }), { repeating = true })

-- Foco
local dirs = { { "LEFT", "left" }, { "H", "left" }, { "RIGHT", "right" }, { "L", "right" },
               { "UP", "up" }, { "K", "up" }, { "DOWN", "down" }, { "J", "down" } }
for _, d in ipairs(dirs) do
    hl.bind(M .. d[1],                 hl.dsp.focus({ direction = d[2] }))
    hl.bind(M .. "CTRL + " .. d[1],    hl.dsp.window.move({ direction = d[2] }))
end
-- Monitores
for _, d in ipairs({ { "LEFT", "l" }, { "RIGHT", "r" }, { "UP", "u" }, { "DOWN", "d" } }) do
    hl.bind(M .. "SHIFT + " .. d[1],           hl.dsp.focus({ monitor = d[2] }))
    hl.bind(M .. "SHIFT + CTRL + " .. d[1],    hl.dsp.window.move({ monitor = d[2] }))
end

-- Workspaces
for i = 1, 9 do
    hl.bind(M .. i,             hl.dsp.focus({ workspace = i }))
    hl.bind(M .. "CTRL + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(M .. "TAB",                   hl.dsp.focus({ workspace = "previous" }))
hl.bind(M .. "mouse_down",            hl.dsp.focus({ workspace = "e+1" }))
hl.bind(M .. "mouse_up",              hl.dsp.focus({ workspace = "e-1" }))
hl.bind(M .. "CTRL + mouse_down",     hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(M .. "CTRL + mouse_up",       hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(M .. "mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(M .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshots
hl.bind("CTRL + SHIFT + 1", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | tee ~/Imagens/screenshot_$(date +%F_%H-%M-%S).png | wl-copy"))
hl.bind("CTRL + SHIFT + 2", hl.dsp.exec_cmd("grim - | tee ~/Imagens/screenshot_$(date +%F_%H-%M-%S).png | wl-copy"))
hl.bind("CTRL + SHIFT + 3", hl.dsp.exec_cmd("grim -g \"$(hyprctl activewindow -j | jq -r '\"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])\"')\" - | tee ~/Imagens/screenshot_$(date +%F_%H-%M-%S).png | wl-copy"))

-- Sair / energia
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(M .. "SHIFT + P",      hl.dsp.dpms({ action = "off" }))
hl.bind(M .. "SHIFT + ESCAPE", hl.dsp.exec_cmd("alacritty -e less ~/.config/hypr/hyprland.lua"))

-- Media / brilho
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl stop"),       { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-------------------
---- WINDOWS ------
-------------------
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

hl.window_rule({
    name  = "float-pavucontrol",
    match = { class = "^(org.pulseaudio.pavucontrol)$" },
    float = true,
})
