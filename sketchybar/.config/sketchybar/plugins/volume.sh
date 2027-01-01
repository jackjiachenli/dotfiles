#!/bin/bash

source "$CONFIG_DIR/colors.sh"

# state
case "$SENDER" in
  mouse.clicked)
    osascript -e 'set volume output muted (not (output muted of (get volume settings)))'
    exit 0
    ;;
  volume_change)
    volume="$INFO"
    ;;
  *)
    settings="$(osascript -e 'get volume settings')"
    volume="$(sed -n 's/.*output volume:\([0-9]*\),.*/\1/p' <<< "$settings")"
    grep -q 'output muted:true' <<< "$settings" && volume=0
    ;;
esac

# icon
color="$WHITE"
if [ -z "$volume" ] || [ "$volume" = "0" ]; then
  icon=􀊣 color="$GREY"
elif [ "$volume" -gt 66 ]; then
  icon=􀊩
elif [ "$volume" -gt 33 ]; then
  icon=􀊧
else
  icon=􀊥
fi

sketchybar --set "$NAME" icon="$icon" icon.color="$color"
