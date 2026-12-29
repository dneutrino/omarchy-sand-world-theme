-- Sand World: steel blue frame, windows on lightly frosted glass.
local active_border_color = { colors = { "rgba(86AEDBee)", "rgba(C9AE86cc)" }, angle = 45 }
local inactive_border_color = "rgba(5A4B3E88)"

hl.config({
  general = { col = { active_border = active_border_color, inactive_border = inactive_border_color } },
  group = { col = { border_active = active_border_color, border_inactive = inactive_border_color } },
  decoration = {
    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      new_optimizations = true,
      xray = false,
      noise = 0.02,
      contrast = 0.95,
      brightness = 0.8,
      vibrancy = 0.12,
      vibrancy_darkness = 0.1,
      popups = true,
    },
  },
})

-- Every window gets a light pane of glass. The whole window fades here, so
-- browsers and other apps stay close to solid; fullscreen is always solid.
o.window(".*", { opacity = "0.92 0.88 1.0" })
-- Files and notes: more see-through.
o.window({ tag = "transparent-window" }, { opacity = "0.80 0.76 1.0" })
-- Foot brings its own see-through background (foot.ini), so its letters stay
-- at full brightness.
o.window("^(foot|footclient|org\\.omarchy\\..*)$", { opacity = "1.0 0.96 1.0" })
-- Video, pictures, editing and games keep their true colors.
o.window("^(mpv|vlc|imv|swayimg|com\\.obsproject\\.Studio|org\\.kde\\.kdenlive|gimp.*|com\\.gabm\\.satty|steam_app_.*|gamescope|org\\.quickshell)$", { opacity = "1.0 1.0 1.0" })

hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-keyboard-panel|omarchy-network-qr)$" },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.3,
})
