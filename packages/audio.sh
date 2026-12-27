#!/usr/bin/env bash

sudo pacman -Syu \
	pipewire \
	pipewire-pulse \
	playerctl \
	wireplumber \
	alsa-utils \
	sof-firmware

systemctl --user enable wireplumber pipewire pipewire-pulse
