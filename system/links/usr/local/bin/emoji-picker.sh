#!/usr/bin/env bash

emoji=$(echo -e "😂 joy laugh
👍 thumbs up
🙂 smile
😄 big smile
😊 smile happy
❤️ heart
" | fuzzel -d)

[ -n "$emoji" ] && echo "$emoji" | grep -Po "^[^\s]+" | tr -d "\n" | wtype -
