#!/usr/bin/env bash

source ../../bash-helpers.sh

if [[ ! "$1" =~ ^(Amber|Classic|Ice)$ ]]; then
  echo -e "${RED}Err:${RESET} missing style 'Amber', 'Classic' or 'Ice'" >&2
  exit 1
fi

curl -LO https://github.com/LOSEARDES77/Bibata-Cursor-hyprcursor/releases/download/v1.1/hypr_Bibata-Modern-$1.tar.gz
DIR=/dot-files/system/links/usr/share/icons/bibata-${1,,}-hyprcursor
mkdir -p $DIR
tar -zxf hypr_Bibata-Modern-$1.tar.gz -C $DIR
rm hypr_Bibata-Modern-$1.tar.gz
cat "$DIR/manifest.hl"
