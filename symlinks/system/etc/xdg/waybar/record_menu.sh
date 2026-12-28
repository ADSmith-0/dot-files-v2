#!/usr/bin/env bash

OFFSET=255

if [[ "$(cat /etc/hostname)" == "europa" ]]; then
	OFFSET=290
fi

if pgrep -x wf-recorder >/dev/null; then
	record.sh
else
	SCREEN="Screen"
	AREA="Area"

	OPTIONS=("$SCREEN" "$AREA")

	option=$(
		for o in "${OPTIONS[@]}"; do
			printf "%s\n" $o 
		done | /etc/xdg/waybar/scripts/menu.sh "$OFFSET"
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
