#!/bin/bash

source "$CONFIG_DIR/colors.sh"

status="$(pmset -g batt)"
charge="$(grep -Eo '[0-9]+%' <<< "$status" | tr -d '%')"
[ -n "$charge" ] || exit 0

# level
icons=(􀛪 􀛩 􀺶 􀺸 􀛨)
if [ "$charge" -gt 80 ]; then
  icon="${icons[4]}"
elif [ "$charge" -gt 60 ]; then
  icon="${icons[3]}"
elif [ "$charge" -gt 40 ]; then
  icon="${icons[2]}"
elif [ "$charge" -gt 20 ]; then
  icon="${icons[1]}"
else
  icon="${icons[0]}"
fi

# charging
grep -q 'AC Power' <<< "$status" && icon=􀢋

sketchybar --set "$NAME" icon="$icon" icon.color="$WHITE"
