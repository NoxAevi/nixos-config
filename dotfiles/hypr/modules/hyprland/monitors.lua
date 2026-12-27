
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1.25",
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto",
	scale = "1",
	mirror = "eDP-1",
})

hl.config({
	general = {
		allow_tearing = true
	}
})

hl.config({
  xwayland = {
    force_zero_scaling = true
  }
})
