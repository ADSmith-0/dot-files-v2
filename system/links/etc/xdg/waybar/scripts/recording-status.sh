#!/usr/bin/env bash

if pgrep -x wf-recorder >/dev/null; then
	echo '{"text":" <span foreground=\"#dd4960\">● REC</span>  ■ Stop","class":"recording","tooltip":"Stop recording"}'
else
	echo '{"text":"<span size=\"large\">\ue1a5</span>","class":"idle"}'
fi
