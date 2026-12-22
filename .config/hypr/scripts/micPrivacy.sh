#!/usr/bin/env bash
# Turn the rules in ../privacy.lua on while an app records from the microphone,
# and off otherwise. Mic detection is shared with the waybar module, which prints
# an empty text when the mic is not in use.
state_file="${XDG_RUNTIME_DIR:-/tmp}/hypr-mic-privacy"

# Only one watcher at a time
exec 9>"$state_file.lock"
flock -n 9 || exit 0

# Without a watcher the rules must stay on
trap 'rm -f "$state_file"; hyprctl eval "setPrivacy(true)" >/dev/null 9>&-' EXIT
trap 'exit' INT TERM HUP

while true; do
  last=""
  while read -r line; do
    if [ "$line" = '{"text": ""}' ]; then state=off; else state=on; fi
    [ "$state" = "$last" ] && continue
    last=$state
    echo "$state" >"$state_file"
    [ "$state" = on ] && value=true || value=false
    hyprctl eval "setPrivacy($value)" >/dev/null
  done < <(exec setsid ~/.config/waybar/scripts/audioSourceStatus.sh --follow --in-use 9>&-)
  sleep 5 # the audio server went away: retry
done
