#!/bin/bash

source "$CONFIG_DIR/colors.sh"

focused="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
occupied=$'\n'"$(aerospace list-workspaces --monitor all --empty no)"$'\n'

args=()
for i in {1..9}; do
  icon="$i" color="$WHITE" drawing=on
  if [ "$i" = "$focused" ]; then
    icon=􀑌
  elif [[ $occupied != *$'\n'"$i"$'\n'* ]]; then
    color="$GREY"
    [ "$i" -gt 5 ] && drawing=off
  fi
  args+=(--set "workspace.$i" icon="$icon" icon.color="$color" drawing="$drawing")
done

sketchybar "${args[@]}"
