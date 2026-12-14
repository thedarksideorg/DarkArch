-- =========================================================================
-- Global Safeguard: Ignore App-Initiated Maximize Requests
-- Prevents apps like Kitty or Chrome from hijacking tiles or floating geometry
-- =========================================================================
hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})

-- =========================================================================
-- Picture-in-Picture (PiP) Placement & Sizing
-- At 4K with scale = 1.5, 840x472 logical = 1260x708 physical (clean 16:9)
-- =========================================================================
local pip_w = 840
local pip_h = 472
local pip_pad_x = 30
local pip_pad_y = 210

hl.window_rule({
  name = "pip-placement",
  match = { title = "^([Pp]icture[- ]in[- ][Pp]icture)$" },
  float = true,
  pin = true,
  keep_aspect_ratio = true,
  size = { pip_w, pip_h },
  move = { "monitor_w - window_w - " .. pip_pad_x, pip_pad_y },
})

-- Fallback if Chrome spawns the PiP window before updating its title
hl.on("window.title", function(w)
  if not w or not w.title then return end
  if w.title:match("^[Pp]icture[%-%s]in[%-%s][Pp]icture$") and not w.floating then
    hl.dispatch(hl.dsp.window.float({ action = "set", window = w }))
    hl.dispatch(hl.dsp.window.pin({ window = w }))
    hl.dispatch(hl.dsp.window.resize({ x = pip_w, y = pip_h, exact = true, window = w }))
  end
end)

-- =========================================================================
-- Smart Auto-Float for Sudo/Polkit Prompts, Utility GUIs, & Dialogs
-- (Leaves full apps like Chrome and Thunar strictly tiled)
-- =========================================================================
local float_classes = {
  "^(hyprpolkitagent)$",
  "^(org\\.pulseaudio\\.pavucontrol|pavucontrol)$",
  "^(blueman-manager)$",
  "^(nwg-look)$",
  "^(qt5ct|qt6ct)$",
  "^(xdg-desktop-portal-gtk)$",
  "^(com\\.gabm\\.satty)$",
}

for i, cls in ipairs(float_classes) do
  hl.window_rule({
    name = "auto-float-utility-" .. i,
    match = { class = cls },
    float = true,
    center = true,
  })
end

-- Float Thunar progress/rename popups & generic Open/Save dialogs without floating Thunar itself
hl.window_rule({
  name = "auto-float-dialogs",
  match = { title = "^(File Operation Progress|Rename .*|Open File.*|Save File.*|Choose .*)$" },
  float = true,
  center = true,
})

-- =========================================================================
-- Chrome In-Tile Video Fullscreen ('f') + Manual True Fullscreen (SUPER+F)
-- =========================================================================
local allow_true_fullscreen = false

hl.on("window.fullscreen", function(w)
  if not w or allow_true_fullscreen then return end
  if w.class == "google-chrome" and w.fullscreen == 2 then
    hl.dispatch(hl.dsp.window.fullscreen_state({
      internal = 0,
      client = 2,
      window = w,
    }))
  end
end)

hl.bind("SUPER + F", function()
  local w = hl.get_active_window()
  if not w then return end
  if w.fullscreen == 2 then
    hl.dispatch(hl.dsp.window.fullscreen_state({ internal = 0, client = -1, window = w }))
  else
    allow_true_fullscreen = true
    hl.dispatch(hl.dsp.window.fullscreen_state({ internal = 2, client = -1, window = w }))
    hl.timer(function() allow_true_fullscreen = false end, { timeout = 150, type = "oneshot" })
  end
end, { description = "Toggle true monitor fullscreen" })
