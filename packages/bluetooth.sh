#!/usr/bin/env bash

# Bluetooth packages
sudo pacman -Syu \
	bluez \
	bluez-utils

# Enable bluetooth service
sudo systemctl enable bluetooth.service
