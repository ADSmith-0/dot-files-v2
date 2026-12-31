#!/usr/bin/env bash

sudo pacman -Syu \
	alacritty \
	zsh \
	tmux

cd src
./oh-my-zsh.sh
./tpm.sh
./nvim.sh

cd ../../scripts
./fix-undercurl.sh
