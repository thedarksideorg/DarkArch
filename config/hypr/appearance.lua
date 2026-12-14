hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 20,
    border_size = 2,

    col = {
      active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },

    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },

  dwindle = {
    preserve_split = true,
  },

  decoration = {
    rounding = 10,
    rounding_power = 2,

    -- Keep apps solid; Kitty handles its own 0.90 terminal-only transparency
    active_opacity = 1.0,
    inactive_opacity = 1.0,

    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = 0xee1a1a1a,
    },

    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      vibrancy = 0.2,
    },
  },
})
