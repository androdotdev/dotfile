hl.config({
  xwayland = {
    force_zero_scaling = true,
  },

  ecosystem = {
    enforce_permissions = true,
  },
})

hl.permission({ binary = "/usr/bin/hyprlock", type = "screencopy", mode = "allow" })
hl.permission({ binary = "/usr/bin/grim", type = "screencopy", mode = "allow" })
