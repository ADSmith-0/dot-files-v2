#!/usr/bin/env bash

if pgrep -x wf-recorder >/dev/null; then
	pkill -SIGINT -x wf-recorder
else
	mkdir -p "$HOME/Videos"
	outfile="$HOME/Videos/$(date +"%F_%T").mp4"
	if [ "$1" == "area" ]; then
		wf-recorder -g "$(slurp)" -f "$outfile" >/dev/null 2>&1 &
	else
		wf-recorder -f "$outfile" >/dev/null 2>&1 &
	fi
fi
