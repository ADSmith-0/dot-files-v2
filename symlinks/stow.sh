#!/usr/bin/env bash
set -e

source ../bash-helpers.sh

./diff.sh

if [[ "$1" == "system" ]]; then
  sudo stow -t / --no-folding system
  exit 0
fi

if [[ "$1" == "user" ]]; then
  stow -t /home/"$USER" --no-folding shared
  stow -t /home/"$USER" --no-folding "$USER"
  exit 0
fi

echo -e "${RED}Err:${RESET} incorrect parameter" >&2
exit 1
