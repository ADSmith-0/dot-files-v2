#!/usr/bin/env bash

set -e

# Node/NPM
./nvm.sh

# PNPM
curl -fsSL https://get.pnpm.io | sh -

# Nix
sudo pacman -Sy nix

# Rust, from here: https://rust-lang.org/tools/install/
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
exec zsh

