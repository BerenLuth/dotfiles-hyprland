
hl.on("hyprland.start", function()
  hl.exec_cmd("/usr/bin/dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE && systemctl --user stop xdg-desktop-portal-hyprland && systemctl --user restart xdg-desktop-portal")
  hl.exec_cmd("waybar")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("~/.config/hypr/scripts/micPrivacy.sh") -- privacy.lua rules only while the mic is in use
  hl.exec_cmd("~/.config/hypr/scripts/rofiWindowIcons.py") -- icons for the rofi window tab
--  hl.exec_cmd("swaync") -- starts with d-bus already
  hl.exec_cmd("hyprsunset")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("hyprpm reload")
  hl.exec_cmd("openrgb --server && sleep 2 && openrgb -m static -c FF4400")
  hl.exec_cmd('syshud -m "0 0 64 0"')
  hl.exec_cmd("wal -i ~/.config/hypr/wallpaper/wallpaper && openrgb -c $(wal-accent)")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("gnome-keyring-daemon --start --components=secrets,ssh &")

  hl.exec_cmd("sleep 2 && keepassxc &")
  hl.exec_cmd("sleep 3 && nm-online --quiet --timeout 120 && megasync --minimized")
  hl.exec_cmd("sleep 3 && \
    nm-online --quiet --timeout 120 && \
    rclone mount \"onedrive\": ~/OneDrive \
      --vfs-cache-mode full \
      --cache-dir ~/.cache/rclone \
      --vfs-cache-max-size 50G \
      --vfs-cache-max-age 24h \
      --vfs-cache-poll-interval 1m \
      --dir-cache-time 10m \
      --poll-interval 1m"
  )


  -- Disable bluetooth on startup
  hl.exec_cmd("bluetoothctl list | grep -q \"Controller\" && bluetoothctl power off")

  -- Set microphone (default source) volume to 30%
  hl.exec_cmd("sleep 2 && wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 30%")

  -- clipboard manager
  hl.exec_cmd("wl-paste --type text --watch cliphist store # Stores only text data")
  hl.exec_cmd("wl-paste --type image --watch cliphist store # Stores only image data")

  -- Hooks for power profiles management
  hl.exec_cmd("~/.local/bin/power-profile-dbus-daemon.sh")

  -- exec-once = bongocat -c ~/.config/bongocat/bongocat.conf &

  -- Cursor
  hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 22")
end)
