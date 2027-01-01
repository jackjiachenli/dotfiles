#!/bin/bash

# toggle
if [ "$(sketchybar --query wifi | jq -r .geometry.drawing)" = "on" ]; then
  drawing=off
  width=34
else
  drawing=on
  width=18
fi

sketchybar --set volume drawing="$drawing" \
           --set wifi drawing="$drawing" \
           --set battery drawing="$drawing" \
           --set search drawing="$drawing" \
           --set control drawing="$drawing" \
           --set "$NAME" icon.width="$width"
