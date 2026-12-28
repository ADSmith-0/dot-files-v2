#!/usr/bin/env bash

OFFSET=285

if [[ "$(cat /etc/hostname)" == "europa" ]]; then
	OFFSET=315
fi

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
		screenshot.sh
		;;
	"$AREA")
		screenshot.sh area
		;;
esac
