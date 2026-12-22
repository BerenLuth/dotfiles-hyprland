#!/usr/bin/env bash
# Rofi script mode: clipboard history tab (see `man rofi-script`).
# wl-copy stays in the background, so its output must be detached or rofi hangs.
if [ "${ROFI_RETV:-0}" = 0 ]; then
  printf '\0no-custom\x1ftrue\n'
  cliphist list
elif [ "$ROFI_RETV" = 1 ]; then
  printf '%s\n' "$1" | cliphist decode | wl-copy >/dev/null 2>&1
fi
