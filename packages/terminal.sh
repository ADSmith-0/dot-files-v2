#!/usr/bin/env bash

sudo pacman -Syu \
	alacritty \
	zsh \
	tmux

./src/oh-my-zsh.sh
./src/tpm.sh
./src/nvim.sh
