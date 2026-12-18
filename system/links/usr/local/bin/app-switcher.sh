#!/usr/bin/env bash

app=$(hyprctl clients -j | jq 'sort_by(.workspace.id) | .[] | .initialTitle + " - " + .title + "\t" + "[" + .address + "]"' -r | fuzzel -d | grep -Po "(?<=\[).*?(?=\])")

hyprctl dispatch "hl.dsp.focus({ window = \"address:$app\" })"
