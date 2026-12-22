#!/usr/bin/env bash

if pgrep -x wf-recorder >/dev/null; then
	record.sh
else
	SCREEN="Screen"
	AREA="Area"

	OPTIONS=("$SCREEN" "$AREA")

	option=$(
		for o in "${OPTIONS[@]}"; do
			printf "%s\n" $o 
		done | $HOME/.config/waybar/scripts/menu.sh "$1"
	)

	case $option in
		"$SCREEN")
			record.sh
			;;
		"$AREA")
			record.sh area
			;;
	esac
fi
