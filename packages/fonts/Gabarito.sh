#!/usr/bin/env bash

curl -LO https://fonts.gstatic.com/s/gabarito/v9/QGYtz_0dZAGKJJ4t3EtvUYTknuBJ.ttf
sudo mv QGYtz_0dZAGKJJ4t3EtvUYTknuBJ.ttf /usr/share/fonts/TTF/Gabarito.ttf
fc-cache -fv
