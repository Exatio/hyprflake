#!/usr/bin/env bash

mapfile -t MONS < <(hyprctl monitors -j | jq -r '.[].name')

WS=90
for m in "${MONS[@]}"; do
    hyprctl dispatch "hl.dsp.workspace.move({ workspace = \"$WS\", monitor = \"$m\" })"
    hyprctl dispatch "hl.dsp.focus({ monitor = \"$m\" })"
    hyprctl dispatch "hl.dsp.focus({ workspace = \"$WS\" })"
    WS=$((WS+1))
done
