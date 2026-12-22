#!/usr/bin/env bash

SUSPEND="Suspend"
HIBERNATE="Hibernate"
REBOOT="Reboot"
SHUTDOWN="Shutdown"

OPTIONS=("$SUSPEND" "$HIBERNATE" "$REBOOT" "$SHUTDOWN")

option=$(
	for o in "${OPTIONS[@]}"; do
		printf "%s\n" $o 
	done | $HOME/.config/waybar/scripts/menu.sh
)

case $option in
	"$SUSPEND")
		systemctl suspend
		;;
	"$HIBERNATE")
		systemctl hibernate
		;;
	"$REBOOT")
		reboot
		;;
	"$SHUTDOWN")
		hyprshutdown
		;;
esac
