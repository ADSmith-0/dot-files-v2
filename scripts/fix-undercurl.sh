#!/usr/bin/env bash

source ../bash-helpers.sh

already_exists=$(infocmp -l -x | grep Smulx | wc -l)

if [[ "$already_exists" -gt 0 ]]; then
	echo -e "${GREEN}Ok:${RESET} undercurl already supported"
	exit 0
fi

file=/tmp/${TERM}.ti

if [[ -f "$file" ]]; then
	rm "$file"
fi

# Fix from here: https://dev.to/anurag_pramanik/how-to-enable-undercurl-in-neovim-terminal-and-tmux-setup-guide-2ld7

# Write infocmp to a file
infocmp > "$file"

# Append the undercurl code
perl -pi -e "s/(smul=.+?,)/\1 Smulx=\E[4:%p1%dm,/" "$file"

# Reload the terminfo
tic -x "$file"

echo -e "${GREEN}Ok:${RESET} undercurl now supported"
