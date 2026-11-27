-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

require("programs")

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("cybersyn-theme-set apocalypsis")
	hl.exec_cmd("systemctl --user start hyprpolkitagent & gnome-keyring-daemon --start --components=secrets")
	hl.exec_cmd("kitty -1 --start-as=hidden")
end)
