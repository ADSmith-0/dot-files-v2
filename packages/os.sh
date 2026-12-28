#!/usr/bin/env bash

# Greeter screen
sudo pacman -Syu \
	ly \
	xorg-xauth

# Enable greeter service
sudo systemctl enable ly@tty1.service
sudo systemctl disable getty@tty1.service

sudo pacman -Sy hyprland

# Blue light filter
sudo pacman -Sy hyprsunset

# Brightness control
sudo pacman -Sy brightnessctl

# File manager
sudo pacman -Sy nautilus

# Notification daemon
sudo pacman -Sy swaync

# Popup that asks for password to authenticate
sudo pacman -Sy hyprpolkitagent

# Enable background wallpapers
sudo pacman -Sy hyprpaper

# Cursor
sudo pacman -Sy hyprcursor

# Idle manager
sudo pacman -Sy hypridle

# Locking utility
sudo pacman -Sy hyprlock

# Shutdown utility
sudo pacman -Sy hyprshutdown

# Colour picker utility
sudo pacman -Sy hyprpicker

# Allows screen-sharing global shortcuts etc
sudo pacman -Sy xdg-desktop-portal-hyprland

# Qt Wayland Support
sudo pacman -Sy \
	qt5-wayland \
	qt6-wayland

# Screenshotting
sudo pacman -Sy \
	grim \
	slurp

# Screen recording
# TODO: Potentially replace with something better?
sudo pacman -Sy wf-recorder

# Task bar
sudo pacman -Sy waybar

# Program picker
sudo pacman -Sy fuzzel

DIR=~/.config/hypr/plugins
mkdir -p "$DIR"
cd "$DIR"
git clone https://github.com/zjeffer/split-monitor-workspaces.git
