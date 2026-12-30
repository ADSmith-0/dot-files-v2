#!/usr/bin/env bash

sudo pacman -Sy docker
systemctl enable --now docker
sudo usermod -aG docker $USER
