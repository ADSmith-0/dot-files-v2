local Utils = require("config.Utils")

if Utils.get_hostname() == "ganymede" then
	hl.monitor({
		output   = "DP-2",
		mode     = "1920x1080@80",
		position = "0x0",
		scale    = 1,
	})
	hl.monitor({
		output   = "DP-1",
		mode     = "1920x1080@80",
		position = "1920x0",
		scale    = 1,
	})
else
	hl.monitor({
		output   = "",
		mode     = "1920x1080@60",
		position = "0x0",
		scale    = 1,
	})
end


