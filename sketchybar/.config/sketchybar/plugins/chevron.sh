#!/bin/bash

# toggle
sketchybar --set volume drawing=toggle \
           --set wifi drawing=toggle \
           --set battery drawing=toggle \
           --set search drawing=toggle \
           --set control drawing=toggle

# width
width=18
[ "$(sketchybar --query wifi | jq -r .geometry.drawing)" = "off" ] && width=34
sketchybar --set "$NAME" icon.width="$width"
