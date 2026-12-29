#!/usr/bin/env bash

set -e

source ../bash-helpers.sh

dirs=$(fd --type dir --exact-depth 1 --exclude "shared" --exclude "system" .)

for d1 in $dirs; do
	for d2 in $dirs; do
		if [[ "$d1" == "$d2" ]]; then
			continue
		fi
		cd $d1
			for f in $(fd --type file --hidden .); do
				if [[ ! -f ../"$d2"/"$f" ]]; then
					echo -e "${RED}Err:${RESET} user profiles mismatched - file ${GREEN}$f${RESET} from ${GREEN}$d1${RESET} not found in directory ${GREEN}$d2${RESET}" >&2
					exit 1
				fi
			done
		cd ..
	done
done
