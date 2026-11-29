#!/bin/bash
# swaync status for the vertical waybar: put the notification count on its
# own line under the bell, and drop it entirely when there are none.
# If waybar exits without stopping us (e.g. `killall waybar`), take this whole
# pipeline down too instead of leaving orphans. Waybar starts each script in its
# own process group, so this only ever targets our own processes.
( tail --pid="$PPID" -f /dev/null 2>/dev/null; kill -- -$$ 2>/dev/null ) &
swaync-client -swb | sed -u -E \
  -e 's/"text": *"0?"/"text": ""/' \
  -e 's/"text": *"([0-9]+)"/"text": "\\n\1"/'
