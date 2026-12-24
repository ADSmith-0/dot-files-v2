#!/usr/bin/env bash

SUSPEND="Suspend"
HIBERNATE="Hibernate"
REBOOT="Reboot"
LOGOUT="Logout"
SHUTDOWN="Shutdown"

OPTIONS=("$SUSPEND" "$HIBERNATE" "$REBOOT" "$LOGOUT" "$SHUTDOWN")

option=$(
	for o in "${OPTIONS[@]}"; do
		printf "%s\n" $o 
	done | /etc/xdg/waybar/scripts/menu.sh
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
	"$LOGOUT")
		hyprshutdown
		;;
	"$SHUTDOWN")
		shutdown now
		;;
esac
