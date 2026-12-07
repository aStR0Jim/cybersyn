hl.config({
	input = {
		kb_layout = "es,ru",
		kb_variant = ",mnemonic",
		kb_model = "",
		kb_options = "grp:alt_space_toggle",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},

		numlock_by_default = true,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "razer-razer-deathadder-essential",
	sensitivity = -0.8,
	accel_profile = "adaptative",
})
