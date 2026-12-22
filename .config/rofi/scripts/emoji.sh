#!/usr/bin/env bash
# Rofi script mode: emoji tab. Copies the selected emoji to the clipboard.
if [ "${ROFI_RETV:-0}" = 0 ]; then
  printf '\0no-custom\x1ftrue\n'
  grep -v -e '#' -e '^[[:space:]]*$' "$HOME/.config/rofi/scripts/emoji_and_extra.txt"
elif [ "$ROFI_RETV" = 1 ]; then
  read -r emoji _ <<< "$1"
  printf '%s' "$emoji" | wl-copy >/dev/null 2>&1
fi
