#!/usr/bin/env bash

X=0

if [ "$1" != "" ]; then
	X=$1
fi

fuzzel --dmenu \
	--anchor top-right \
	--hide-prompt \
	--font "JetBrainsMono NFM SemiBold:size=6" \
	--width 10 \
	--use-bold \
	--minimal-lines \
	--border-width 2 \
	--x-margin $X \
	--y-margin 1 \
	--horizontal-pad 10 \
	--vertical-pad 10 \
	--keyboard-focus on-demand
