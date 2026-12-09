---------------------
---- MY PROGRAMS ----
---------------------



-- Set programs that you use
local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "~/.config/rofi/launchers/type-1/launcher.sh"
local mainMonitor = "eDP-1"

require("monitors")
require("execs")
local colors = dofile(os.getenv("HOME") .. "/.cache/wal/colors.lua")
local monitors = dofile(os.getenv("HOME") .. "/.config/hypr/custom/monitor.lua")

hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GDK_SCALE", "1.67")

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,

    border_size = 2,

    col = {
      active_border = {
        colors = { colors.color1, colors.color10 },
        angle = 45,
      },
      inactive_border = "rgba(000000aa)"
    },

    resize_on_border = false,

    allow_tearing = false,

    layout = "dwindle",

    snap = {
      enabled = false,
    }
  },

  xwayland = {
    force_zero_scaling = true,
  },

  group = {
    groupbar = {
            blur = true,
            gradient_rounding = 16,
            gradient_round_only_edges = false,
            text_color = "rgba(000000ff)",
            text_color_inactive = "rgba(000000dd)",
            font_size = 15,
            height = 24,
            font_weight_active = "bold",
            indicator_height = 0,
            rounding = 10,
            gradients = true,
            gaps_out = 4,
            gaps_in = 4,
            disable_when_only = true,
      col = {
                -- active = colors.color1,
        active = "rgba(FCCA0588)",
        inactive = "rgba(00000033)",
      }
    }
  },

  decoration = {
    rounding = 8,
    rounding_power = 2,

    active_opacity = 1.0,
    inactive_opacity = 1.0,

    shadow = {
      enabled = true,
      range = 4,
      render_power = 2,
      color = "rgba(1a1a1aee)",
      sharp = false,
    },

    blur = {
      enabled = true,
      size = 5,
      passes = 4,
      noise = 0.10,
      contrast = 0.8,
      brightness = 1,

      popups = true,
      vibrancy = 0.1696,
      xray = false,

      variant = "haze",

      special = true,
      acrylic = {
                aberration = 0.25,
                bulb = 20,
                clarity = 0.5,
                refraction = 48,

      },

      aurora = {
        intensity = 1,
        speed = 4,
      },

      fluid_jar = {
        distortion = 9,
        fill_amount = 0.7,
        mass = 0.5,
        precision = 1,
        turbulence = 2,
      }
    },

    motion_blur = {
      enabled = true,
    },

    wobble = {
      enabled = false,
      mesh = 32,
      stiffness = 1000,
      damping = 12,
      mass = 1,
      intensity = 1,
    },

    glow = {
      enabled = false,
    }

  },


  binds = {
    hide_special_on_workspace_change = true,
  },

  animations = {
    enabled = true,
  },

  dwindle = {
    preserve_split = true,
    default_split_ratio = 1.3,
  },

  master = {
    new_status = "master",
  },

  scrolling = {
    column_width = 0.85,
    follow_focus = true,
    follow_min_visible = 0.1,
    focus_fit_method = 1,
    direction = "right",
  },

  misc = {
    force_default_wallpaper = -1,
    disable_hyprland_logo = true,
    animate_manual_resizes = true,
    focus_on_activate = true,
  },

  render = {
    -- Don't switch the monitor to HDR when a fullscreen app (e.g. Chromium) requests it:
    -- eDP-1 runs at 8 bit sRGB, so the switch fails and causes flashing / washed out colors
    cm_auto_hdr = 0,
  },

  input = {
    kb_layout = "it",
    kb_options = "caps:escape_shifted_capslock",

    follow_mouse = 1,

    sensitivity = 0,

    touchpad = {
      natural_scroll = true,
    },

    numlock_by_default = true,
    accel_profile = "adaptive",
  },

  gestures = {
    workspace_swipe_distance = 700,
    workspace_swipe_cancel_ratio = 0.2,
    workspace_swipe_min_speed_to_force = 5,
    workspace_swipe_direction_lock = true,
    workspace_swipe_direction_lock_threshold = 10,
    workspace_swipe_create_new = true
  }
})


hl.curve("myBezier", {
    type = "bezier",
    points = {{0.16, 1}, {0.3, 1}}
})


hl.curve("myBezierOvershoot", {
    type = "bezier",
    points = {{0.16, 1}, {0.3, 1.05}}
})

hl.curve( "mySpring", { type = "spring", mass = 1, stiffness =400, damping = 30 } )

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 3,
    -- bezier = "myBezier",
    spring = "mySpring",
    style = "slide"
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 4,
    bezier = "myBezier",
    style = "slide 80%"
})

-- hl.animation({
--     leaf = "border",
--     enabled = true,
--     speed = 5,
--     bezier = "default"
-- })

-- hl.animation({
--     leaf = "borderangle",
--     enabled = true,
--     speed = 3,
--     bezier = "default"
-- })

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3,
    bezier = "default"
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2,
    -- bezier = "myBezierOvershoot",
    spring = "mySpring",
    style = "slidevert"
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 3,
    bezier = "myBezier",
    style = "slidevert"
})

hl.animation({ leaf = "border", enabled = true, speed = 10, spring = "mySpring"})
hl.animation({ leaf = "borderangle", enabled = true, speed = 10, spring = "mySpring", style = "loop"})
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 10, spring = "mySpring"})




-- Workspaces from 1 to 5 are assigned to monitor $mainMonitor
for i = 1, 5 do
  hl.workspace_rule({ workspace = tostring(i), monitor = monitors.mainMonitor})
end

for i = 6, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = monitors.secondaryMonitor })
end

hl.workspace_rule({ workspace = 2, layout = "scrolling"})
hl.workspace_rule({ workspace = 3, layout = "scrolling"})

require("hyprbinds")
require("gestures")
require("hyprrules")
require("privacy")
