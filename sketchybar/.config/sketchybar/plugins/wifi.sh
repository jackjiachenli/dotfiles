#!/bin/bash

source "$CONFIG_DIR/colors.sh"

if ipconfig getifaddr en0 > /dev/null; then
  sketchybar --set "$NAME" icon=􀙇 icon.color="$WHITE"
else
  sketchybar --set "$NAME" icon=􀙈 icon.color="$GREY"
fi
