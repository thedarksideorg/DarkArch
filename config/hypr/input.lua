hl.config({
  input = {
    -- 2 = Click-to-focus (hovering never steals focus; scroll wheel still scrolls unfocused windows)
    follow_mouse = 2,
    mouse_refocus = false,
    -- 0 = Prevents tiled windows stealing focus from floating windows.
    float_switch_override_focus = 0,
  },
})
