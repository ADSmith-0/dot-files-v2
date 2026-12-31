#!/usr/bin/env bash

source ../bash-helpers.sh

already_exists=$(infocmp -l -x | grep Smulx | wc -l)

file=/tmp/${TERM}.ti

if [[ -f "$file" ]]; then
	rm "$file"
	echo -e "${BLUE}Info:${RESET} file already exists, overwriting..."
fi

# Fix from here: https://dev.to/anurag_pramanik/how-to-enable-undercurl-in-neovim-terminal-and-tmux-setup-guide-2ld7

# Write infocmp to a file
infocmp > "$file"

# Append the undercurl code
perl -pi -e 's/(smul=.+?,)/$1 Smulx=\\E[4:%p1%dm,/' "$file"

# Reload the terminfo
tic -x "$file"

echo -e "${GREEN}Ok:${RESET} undercurl now supported"
