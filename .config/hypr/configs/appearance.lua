hl.config({
  general = {
    gaps_in          = 2,
    gaps_out         = 8,

    border_size      = 2,

    col              = {
      active_border = {
        colors = { "rgba(5eead4ff)", "rgba(818cf8ff)" },
        angle = 45,
      },
      inactive_border = "rgba(64748b99)",
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
    allow_tearing    = false,

    layout           = "scrolling",
  },

  decoration = {
    rounding         = 10,
    rounding_power   = 2,

    -- Change transparency of focused and unfocused windows
    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    shadow           = {
      enabled      = true,
      range        = 4,
      render_power = 3,
      color        = "0xee1a1a1a",
    },

    blur             = {
      enabled  = false,
      size     = 3,
      passes   = 1,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },
})


hl.config({
  input = {
    kb_layout    = "us",
    kb_variant   = "",
    kb_model     = "",
    kb_options   = "",
    kb_rules     = "",

    follow_mouse = 1,

    sensitivity  = -0.5, -- -1.0 - 1.0, 0 means no modification.

    touchpad     = {
      natural_scroll = true,
      scroll_factor = 1
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace"
})
