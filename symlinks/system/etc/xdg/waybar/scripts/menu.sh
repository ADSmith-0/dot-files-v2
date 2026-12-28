#!/usr/bin/env bash

X=0

if [ "$1" != "" ]; then
	X=$1
fi

FONT_SIZE=11

if [[ "$(cat /etc/hostname)" == "europa" ]]; then
	FONT_SIZE=6
fi


fuzzel --dmenu \
	--anchor top-right \
	--hide-prompt \
	--font "JetBrainsMono NFM SemiBold:size=${FONT_SIZE}" \
	--width 10 \
	--line-height $(( $FONT_SIZE * 2 )) \
	--use-bold \
	--minimal-lines \
	--border-width 2 \
	--x-margin $X \
	--y-margin 1 \
	--horizontal-pad 10 \
	--vertical-pad 10 \
	--keyboard-focus on-demand
