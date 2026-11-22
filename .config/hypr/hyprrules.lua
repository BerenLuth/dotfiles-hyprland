local terminal = "kitty"

local screenMarginTop = 16
local screenMarginRight = 64
local toolWidth = 800
local toolHeight = 500
local topRightToolPosition = { "monitor_w-".. toolWidth + screenMarginRight, screenMarginTop }


---------------------
-- WORKSPACE RULES --
---------------------

-- Map of workspace -> command to launch when created empty
local on_empty_apps = {
    ["special:magic"] = terminal .. ' --class="magic-terminal" tmux new-session -A -s magic',
    ["special:music"] = "feishin",
    ["special:todo"]  = 'chromium --app="https://to-do.live.com/tasks/myday"',
    ["special:ai-chat"] = "chromium --app=\"https://claude.ai\"",
    ["6"]               = "Telegram | telegram-desktop",
    ["4"] = terminal .. " --class=\"git-terminal\""
}

-- Executes the commands based on the workspace, if empty
hl.on("workspace.created", function(ws)
    if not ws.is_empty then return end

    local cmd = on_empty_apps[ws.name]
    if cmd then
        hl.exec_cmd(cmd, { workspace = ws.name .. " silent" })
    end
end)



-- SMART GAPS
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, rounding = 0 })

-----------------------
-- APPLICATION RULES --
-----------------------

hl.window_rule({
    name = "Terminal",
    match = {
        class = "^(kitty)$",
    },
    fullscreen = false,
    size = { 500, 500}
})

hl.window_rule({
  name = "coding tools",
  match = {
    class = "^(codium|code|code-oss|dev.zed.Zed)$"
  },
  workspace = "2",
})

hl.window_rule({
  name = "git tools",
  match = {
    class = "^(GitKraken|gitui|lazygit)$"
  },
  workspace = "4",
})

hl.window_rule({
  name = "Mail client",
  match = {
    class = "^(org.mozilla.Thunderbird|eu.betterbird.Betterbird)$"
  },
  workspace = "5",
})

hl.window_rule({
    name = "Thunderbird write window",
    match = {
      initial_title = "^(Write: .+no subject.+)$"
    },
    workspace = 5,
    float = true,
    center = true,
    size = { 1000, 850 }
})

hl.window_rule({
  name = "Music player",
  match = {
    class = "^(feishin|Spotify)$"
  },
  workspace = "special:music",
  size = { 1150, 900 },
  rounding = 16,
  pseudo = true,
})

hl.window_rule({
  name = "KDE Connect",
  match = {
    class = "^(org.kde.kdeconnect.app)$"
  },
  workspace = "special:kdeconnect",
})

hl.window_rule({
  name = "Blanket",
  match = {
    class = "^(com.rafaelmardojai.Blanket)$"
  },
  workspace = "special:music",
})

hl.window_rule({
  name = "WhatsApp Web",
  match = {
    title = "^(WhatsApp Web)$"
  },
  workspace = "6",
  tile = true,
})

hl.window_rule({
  name = "Telegram",
  match = {
    title = "Telegram.*"
  },
  workspace = "6",
  pseudo = false,
  size = { 800, 600 },
})

hl.window_rule({
  name = "Telegram Media Viewer",
  match = {
    title = "^(Media viewer)$"
  },
  workspace = "6",
  float = true,
  fullscreen = false,
  center = true,
  size = { "monitor_w*0.95", "monitor_h*0.95" },
})

hl.window_rule({
  name = "Discord",
  match = {
    class = "^(discord|Discord|vesktop)$"
  },
  workspace = "6",
  pseudo = false,
  size = { "monitor_w*0.9", "monitor_h*0.85" },
})

hl.window_rule({
    name = "Browsers",
    match = {
        class = "^(zen|firefox)$"
    },
    workspace = "1",
})


hl.window_rule({
    name = "kitty waybar tool",
    match = {
        class = "kitty-waybar-tool"
    },
    float = true,
    size = { toolWidth, toolHeight },
    move = topRightToolPosition,
    xray = true,
    pin = true,
})

hl.window_rule({
  name ="KeePassXC main window",
  match = {
    class = "org.keepassxc.KeePassXC"
  },
  pin = true,
  float = true,
  size = { 1200, 800 },
  center = true,
  rounding = 16,
})

hl.window_rule({
  name ="KeePassXC floating input",
  match = {
    title = "KeePassXC - Browser Access Request",
  },
  float = true,
  size = { 600, 400 },
  move = { "monitor_w-window_w-16", 54 },
})

hl.window_rule({
  name ="Megasync",
  match = {
    title = "MEGAsync",
  },
  float = true,
  move = { "monitor_w-window_w-48", "cursor_y" },
})

hl.window_rule({
  name = "obsidian",
  match = {
    class = "^(obsidian|md.obsidian.Obsidian)$"
  },
  workspace = "3",
  pseudo = true,
  size = { "monitor_w*0.8", "monitor_h*0.9" },
    opaque = true,
})

hl.window_rule({
  name = "Zotero",
  match = {
    class = "^(Zotero)$"
    },
  workspace = "3",
})

hl.window_rule({
  name = "asana",
  match = {
    class = "chrome-app.asana.com__1_423787392386326_project_1133468030513616_list_1208025421944244-Default"
  },
  workspace = "5",
  pseudo = false,
})

hl.window_rule({
  name = "localsend",
  match = {
    class = "org.localsend.localsend_app"
  },
  float = true,
  size = { 450, 650 },
  move = { "monitor_w-window_w-64", 54 },
  pin = true,
  opacity = 0.8,
  xray = true,
  rounding = 16,
})

hl.window_rule({
  name = "Calculator",
  match = {
    title = "^(gnome-calculator|Calculator|galculator)$"
  },
  float = true,
  size = { 400, 600 },
  move = { "cursor_x-window_w/2", "cursor_y-window_h/2" },
  rounding = 16,
})

hl.window_rule({
  name = "Screenshot tool",
  match = {
    title = "^(Gradia)$"
  },
  float = true,
  size = { "monitor_w*0.9", "monitor_h*0.9" },
  center = true,
  rounding = 16,
  border_size = 4,
})

hl.window_rule({
  name = "Nautilus previewer",
  match = {
    class = "^(org.gnome.NautilusPreviewer)$",
  },
  size = { "monitor_w*0.67", "monitor_h*0.67" },
  center = true,
  float = true,
  rounding = 16,
})

hl.window_rule({
  name = "Calibre viewer",
  match = {
    class = "^(calibre-ebook-viewer)$",
  },
  pseudo = true,
})

hl.window_rule({
  name = "Magic terminal",
  match = {
    class = "magic-terminal"
  },
  fullscreen = true,
})

hl.window_rule({
  name = "Git terminal",
  match = {
    class = "git-terminal"
  },
  pseudo = true,
  rounding = 16,
  size = { "monitor_w*0.83", "monitor_h*0.85" },
})

hl.window_rule({
  name = "ShowMeTheKey",
  match = {
    class = "^(showmethekey-gtk)$"
  },
  float = true,
  size = { 525, 100 },
  move = { "monitor_w - window_w - 32", "monitor_h*0.9" },
  opacity = 0.8,
  rounding = 20,
  pin = true
})

hl.window_rule({
  name = "Zbar",
  match = {
    class = "^(zbar)$"
  },
  float = true,
  size = { 600, 340 },
  move = { "monitor_w - 664", "16" },
  opacity = 0.8,
  rounding = 20,
  pin = true,
})

hl.window_rule({
  name = "Pulseaudio",
  match = {
    class = "^(org.pulseaudio.pavucontrol)$"
  },
  float = true,
  size = { 800, 500 },
  move = { "monitor_w-816", 54 },
  rounding = 16,
})

hl.window_rule({
    name = "Birocio webapps",
    match = {
        class = "chrome-192.168.1.11__-Default",
    },
    float = true,
    pin = true,
    size = { 500, 800 },
    move = { "monitor_w-500-"..screenMarginRight, screenMarginTop },
    rounding = 16,
})

hl.window_rule({
    name = "Microsoft todo",
    match = {
        class = "chrome-to-do.live.com__tasks_myday-Default",
    },
    float = true,
    size = { 500, "monitor_h-32" },
    move = { "monitor_w-516", 16 },
    rounding = 16,
    workspace = "special:todo"
})

hl.window_rule({
    name = "Claude chat",
    match = {
        class = "chrome-claude.ai__-Default",
    },
    float = false,
    pseudo = true,
    size = { "monitor_w-monitor_w*0.2", "monitor_h-100" },
    center = true,
    rounding = 16,
    workspace = "special:ai-chat"
})


-----------------
-- LAYER RULES --
-----------------



hl.layer_rule({
    name = "wlogout",
    match = {
        namespace = "logout_dialog"
    },
    blur = true,
    xray = true,
})

hl.layer_rule({
    name = "swaync",
    match = {
        namespace = "swaync-control-center"
    },
    blur = true,
    xray = true,
    ignore_alpha = 0,
    dim_around = true,
    blur_popups = true,
    no_screen_share = true,
})

hl.layer_rule({
    name = "swaync-notification",
    match = {
        namespace = "swaync-notification-window"
    },
    blur = true,
    xray = true,
    ignore_alpha = 0,
    no_screen_share = true,
})

hl.layer_rule({
    name = "rofi",
    match = {
        namespace = "rofi"
    },
    blur = true,
    ignore_alpha = 0,
    dim_around = true,
    blur_popups = true,
})

hl.layer_rule({
    name = "waybar",
    match = {
        namespace = "waybar"
    },
    blur = true,
    ignore_alpha = 0,
    no_screen_share = true,
    above_lock = false,
})
