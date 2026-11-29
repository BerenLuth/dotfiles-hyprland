#!/bin/bash
# Default audio source (microphone) status as waybar JSON.
#
#   audioSourceStatus.sh                     print the status once
#   audioSourceStatus.sh --follow            print it, then again whenever the
#                                            source, its recorders or the default
#                                            source change (no polling)
#   audioSourceStatus.sh --follow --in-use   same, but print empty text (which
#                                            hides the module) unless an app is
#                                            actually recording from a microphone

follow=false
in_use_only=false
for arg in "$@"; do
  case "$arg" in
    --follow) follow=true ;;
    --in-use) in_use_only=true ;;
  esac
done

json_escape() {
  local s=$1
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  printf '%s' "$s"
}

# True when at least one running (not corked) recording stream reads from a real
# input, ignoring sink monitors (desktop audio capture) and pavucontrol's meters.
mic_in_use() {
  local monitors
  monitors=" $(pactl list short sources 2>/dev/null | awk '$2 ~ /\.monitor$/ {printf "%s ", $1}')"
  pactl list source-outputs 2>/dev/null | awk -v mons="$monitors" '
    BEGIN { RS = "" }
    {
      src = ""
      if (match($0, /\n\tSource: [0-9]+/)) src = substr($0, RSTART + 10, RLENGTH - 10)
      if ($0 ~ /Corked: no/ && $0 !~ /media.name = "Peak detect"/ && index(mons, " " src " ") == 0) found = 1
    }
    END { exit !found }'
}

status_json() {
  if $in_use_only && ! mic_in_use; then
    echo '{"text": ""}'
    return
  fi

  local volume node_name class icon
  volume=$(wpctl get-volume @DEFAULT_SOURCE@ | awk '{print $2*100}')
  node_name=$(wpctl inspect @DEFAULT_SOURCE@ -r | awk -F'=' '/node.nick/ {gsub(/\s*"\s*/,"");print $2}')
  class=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')
  if [ "$class" == "yes" ] || [ "$volume" == "0" ]; then
    class="muted"
    icon="󰍭"
  else
    class="unmuted"
    icon="󰍬"
  fi
  node_name=$(json_escape "$node_name")
  echo "{\"text\":\"$icon\n${volume}%\",\"tooltip\":\"$node_name ${volume}%\",\"percentage\": ${volume:-0}, \"node_name\": \"$node_name\", \"class\": \"$class\", \"alt\": \"$class\"}"
}

last=""
emit() {
  local out
  out=$(status_json)
  if [ "$out" != "$last" ]; then
    echo "$out"
    last=$out
  fi
}

emit
$follow || exit 0

# If waybar exits without stopping us (e.g. `killall waybar`), take this whole
# pipeline down too instead of leaving orphans. Waybar starts each script in its
# own process group, so this only ever targets our own processes.
( tail --pid="$PPID" -f /dev/null 2>/dev/null; kill -- -$$ 2>/dev/null ) &

# "server" covers a change of the default source; "source-output" covers apps
# starting, pausing or stopping a recording.
pactl subscribe | while read -r line; do
  case "$line" in
    *" on source #"* | *" on source-output #"* | *" on server"*) emit ;;
  esac
done
