#!/usr/bin/env bash

DIR=/dot-files/profiles/"$USER"/.tmux/plugins/tpm

sudo mkdir -p "$DIR"

sudo git clone https://github.com/tmux-plugins/tpm "$DIR"
