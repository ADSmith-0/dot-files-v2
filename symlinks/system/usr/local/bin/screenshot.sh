#!/usr/bin/env bash

set -e

OUTPUT_DIR="$HOME/Pictures"
OUTPUT_FILENAME="$HOME/Pictures/Screenshot_$(date +"%F_%T").png"

sleep 0.3

if [ "$1" == "area" ]; then
	grim -c -g "$(slurp)" $OUTPUT_FILENAME
else
	grim -c $OUTPUT_FILENAME
fi

wl-copy < $OUTPUT_FILENAME

notify-send -a "OS" -u normal -t 3000 "Screenshot saved" "To $OUTPUT_FILENAME"
