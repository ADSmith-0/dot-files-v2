local Utils = require("config.Utils")

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function ()
  hl.exec_cmd("hyprsunset")
  hl.exec_cmd("hyprlauncher -d")
  hl.exec_cmd("hypridle")
  hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')
  hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "adw-gtk3"')
  hl.exec_cmd('systemctl --user start hyprpolkitagent')
  hl.exec_cmd("nm-applet")
  hl.exec_cmd("waybar & hyprpaper")
	if Utils.get_user() == "adams-work" then
		hl.exec_cmd("zen")
		hl.exec_cmd("discord")
		hl.exec_cmd("alacritty")
	end
end)
