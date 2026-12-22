#!/usr/bin/env bash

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
		screenshot.sh
		;;
	"$AREA")
		screenshot.sh area
		;;
esac
