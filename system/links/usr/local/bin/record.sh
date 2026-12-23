#!/usr/bin/env bash

set -e

OUTPUT_FILENAME="$HOME/Videos/$(date +"%F_%T").mp4"

if pgrep -x wf-recorder >/dev/null; then
	pkill -SIGINT -x wf-recorder
	notify-send -a "OS" -u normal -t 3000 "Video saved" "To $OUTPUT_FILENAME"
else
	mkdir -p "$HOME/Videos"
	if [ "$1" == "area" ]; then
		wf-recorder -g "$(slurp)" -f "$OUTPUT_FILENAME" >/dev/null 2>&1 &
	else
		wf-recorder -f "$OUTPUT_FILENAME" >/dev/null 2>&1 &
	fi
fi
