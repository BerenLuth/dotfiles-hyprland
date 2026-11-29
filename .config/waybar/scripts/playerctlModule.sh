#!/bin/bash
#   -f  follow: print waybar JSON now and on every player change (no polling).
#       Prints empty text (module hidden) when nothing plays or it's YouTube.
#   -i  exit 0 if non-YouTube media is playing (one-shot check)
#   -p  print the player status once as waybar JSON
#   -t  like -p, with the artist in the text

if [[ "$1" == "-f" ]]; then
  # bash >= 5.2 would expand "&" in ${s//x/y} replacements to the match
  shopt -u patsub_replacement 2>/dev/null
  # Escape for Pango markup, then for a JSON string.
  esc() {
    local s=$1
    s=${s//&/&amp;}
    s=${s//</&lt;}
    s=${s//>/&gt;}
    s=${s//\\/\\\\}
    s=${s//\"/\\\"}
    printf '%s' "$s"
  }
  # If waybar exits without stopping us (e.g. `killall waybar`), take this whole
  # pipeline down too instead of leaving orphans. Waybar starts each script in its
  # own process group, so this only ever targets our own processes.
  ( tail --pid="$PPID" -f /dev/null 2>/dev/null; kill -- -$$ 2>/dev/null ) &
  # playerctl prints nothing until a player shows up; start hidden
  echo '{"text": ""}'
  sep=$'\x1f' # unit separator: never in metadata, and unlike tab it isn't collapsed by read
  playerctl --follow metadata \
    --format "{{status}}$sep{{xesam:url}}$sep{{title}}$sep{{artist}}$sep{{album}}" 2>/dev/null |
    while IFS="$sep" read -r status url title artist album; do
      if [[ -z "$status" || "$url" == *youtube* ]]; then
        echo '{"text": ""}'
        continue
      fi
      if [[ "$status" == "Playing" ]]; then
        icon=$' '
      else
        icon=$' '
      fi
      title=$(esc "$title")
      echo "{\"text\":\"$icon $title\", \"tooltip\":\"<b>"$''" $title</b>\n"$'\U000f0803'" $(esc "$artist")\n"$'\U000f0025'" $(esc "$album")\", \"class\":\"$(esc "$status")\"}"
    done
  exit 0
fi

if [[ "$1" == "-i" ]]; then
  if playerctl status &> /dev/null; then
    url=$(playerctl metadata xesam:url 2> /dev/null || echo "")
    if [[ "$url" == *youtube* ]]; then
      echo "youtube music playing"
      exit 1
    else
      echo "real music playing"
      exit 0
    fi
  else
    exit 1
  fi
fi

if [[ "$1" == "-p" ]]; then
  if playerctl status &> /dev/null; then
    status=$(playerctl status)
    if [[ "$status" == "Playing" ]]; then
      icon=" "
    else
      icon=" "
    fi
    echo "{\"text\":\"$icon $(playerctl metadata title)\", \"tooltip\":\"<b> $(playerctl metadata title)</b>\n󰠃 $(playerctl metadata artist)\n󰀥 $(playerctl metadata album)\", \"class\":\"$status\"}"
  else
    exit 0
  fi
fi

if [[ "$1" == "-t" ]]; then
  if playerctl status &> /dev/null; then
    status=$(playerctl status)
    if [[ "$status" == "Playing" ]]; then
      icon=" "
    else
      icon=" "
    fi
    echo "{\"text\":\"$icon $(playerctl metadata title) - $(playerctl metadata artist)\", \"tooltip\":\"Click to toggle play/pause\", \"class\":\"$status\"}"
  else
    exit 0
  fi
fi
