#!/usr/bin/env bash

VERSION=1.83.0

curl -LO https://github.com/lucide-icons/lucide/releases/download/1.83.0/lucide-font-${VERSION}.zip
sudo unzip lucide-font-1.83.0.zip
rm lucide-font-${VERSION}.zip
sudo mv lucide-font/lucide.ttf /usr/share/fonts/TTF
sudo rm -rf lucide-font
fc-cache -fv
