#!/bin/bash

seconds="$(date +%S)"
sketchybar --set "$NAME" label="$(date '+%a %b %-d  %-I:%M %p')" update_freq="$((60 - 10#$seconds))"
