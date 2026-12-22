#!/usr/bin/env bash
# Rofi script mode: audio output / input tabs. Sets the selected device as default.
# audio-input.sh is a symlink to this file; the name decides which one is shown.
case "$0" in
  *audio-input*) kind=source; tab=4 ;;
  *)             kind=sink;   tab=3 ;;
esac

if [ "${ROFI_RETV:-0}" = 0 ]; then
  printf '\0no-custom\x1ftrue\n'
  default=$(pactl "get-default-$kind")
  # Monitors of outputs are also listed as sources: skip them
  pactl -f json list "${kind}s" |
    jq -r '.[] | select((.name | endswith(".monitor")) | not) | [.name, .description] | @tsv' |
    while IFS=$'\t' read -r name description; do
      active=false
      [ "$name" = "$default" ] && active=true
      printf '%s\0info\x1f%s\x1factive\x1f%s\n' "$description" "$name" "$active"
    done
  command -v pavucontrol >/dev/null && printf 'More options\0info\x1fpavucontrol\n'
elif [ "$ROFI_RETV" = 1 ]; then
  if [ "$ROFI_INFO" = pavucontrol ]; then
    setsid -f pavucontrol -t "$tab" >/dev/null 2>&1
  else
    pactl "set-default-$kind" "$ROFI_INFO" >/dev/null 2>&1
  fi
fi
