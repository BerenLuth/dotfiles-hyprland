#!/usr/bin/env bash
# Show every Hyprland keybind (read live from `hyprctl binds`) in a rofi menu.

theme="$HOME/.config/rofi/launchers/type-1/style-8.rasi"

# Toggle: close the menu if it is already open
pkill -x rofi && exit 0

hyprctl binds -j | jq -r '
  def mods:
    [ (if (.modmask / 64 | floor) % 2 == 1 then "SUPER" else empty end),
      (if (.modmask / 4  | floor) % 2 == 1 then "CTRL"  else empty end),
      (if (.modmask / 8  | floor) % 2 == 1 then "ALT"   else empty end),
      (if  .modmask % 2 == 1                then "SHIFT" else empty end) ];

  def keyname:
    { "mouse:272": "Left click", "mouse:273": "Right click", "mouse:274": "Middle click",
      "mouse:275": "Mouse back", "mouse:276": "Mouse forward",
      "mouse_down": "Scroll down", "mouse_up": "Scroll up" }[.key]
    // (if .key == "" then "code:\(.keycode)" else .key end);

  def desc:
    if .has_description and .description != "" then .description
    else (.dispatcher | capture("HL\\.Dispatcher\\((?<d>[^)]*)\\)").d // "custom function")
    end;

  def esc: gsub("&"; "&amp;") | gsub("<"; "&lt;") | gsub(">"; "&gt;");

  .[]
  | select(.catch_all | not)
  | (mods + [keyname] | join(" + ")) as $combo
  | (if .submap == "" then "" else "<i>[" + (.submap | esc) + "]</i>  " end) as $sub
  | "\($sub)<b>\($combo | esc)</b>   \(desc | esc)"
' | rofi -dmenu -i -markup-rows -no-custom \
        -p "Keybinds" -mesg "Hyprland keybinds" \
        -theme "$theme" > /dev/null
