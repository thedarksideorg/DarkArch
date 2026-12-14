local mainMod = "SUPER"
local terminal = "kitty"
local menu = "walker"
local drawTerminal = os.getenv("HOME") .. "/.config/DarkArch/bin/draw-terminal"
local shotDir = os.getenv("HOME") .. "/Pictures/Screenshots"

-- =========================================================================
-- Core Session, Windows, Launcher, & Terminals
-- =========================================================================
hl.bind(mainMod .. " + SHIFT + Escape", hl.dsp.exit(), { description = "Quit Hyprland" })
hl.bind(mainMod .. " + Escape", hl.dsp.window.close(), { description = "Close active window" })
hl.bind(mainMod .. " + SHIFT + F5", hl.dsp.window.close(), { description = "Close active window (Logitech G5)" })

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu), { description = "Run Walker launcher" })
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(menu), { description = "Run Walker launcher" })

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal), { description = "New tiled terminal" })
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal), { description = "New tiled terminal" })
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd(terminal), { description = "New tiled terminal (Logitech G5)" })

-- Centered 1/4-screen floating terminal (1280x720 logical = 1920x1080 physical at 1.5x scale)
local floatTermRules = { float = true, size = { 1280, 720 }, center = true }
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(terminal, floatTermRules),
  { description = "New floating 720p terminal" })
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(terminal, floatTermRules),
  { description = "New floating 720p terminal" })

-- Draw a floating terminal with slurp
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(drawTerminal), { description = "Draw floating terminal" })

-- =========================================================================
-- Layout, Tiling, & Directional Control (Dwindle)
-- =========================================================================
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit"), { description = "Toggle split direction" })
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Toggle pseudo-tiling" })

-- Move focus (SUPER + Arrows)
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }), { description = "Focus down" })

-- Move active window in direction (SUPER + SHIFT + Arrows)
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }), { description = "Move window left" })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }), { description = "Move window right" })
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }), { description = "Move window up" })
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }), { description = "Move window down" })

-- Pre-select next split direction in Dwindle (SUPER + ALT + Arrows)
hl.bind(mainMod .. " + ALT + left", hl.dsp.layout("preselect l"), { description = "Preselect split left" })
hl.bind(mainMod .. " + ALT + right", hl.dsp.layout("preselect r"), { description = "Preselect split right" })
hl.bind(mainMod .. " + ALT + up", hl.dsp.layout("preselect u"), { description = "Preselect split up" })
hl.bind(mainMod .. " + ALT + down", hl.dsp.layout("preselect d"), { description = "Preselect split down" })

-- =========================================================================
-- Workspaces (Silent Move -> Focus Stays on Current Desktop's Last Window)
-- =========================================================================
for i = 1, 10 do
  local key = i % 10 -- Workspace 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Switch to workspace " .. i })
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }),
    { description = "Move window silently to workspace " .. i })
end

-- Scratchpad (special workspace)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle scratchpad" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic", follow = false }),
  { description = "Send window to scratchpad" })

-- Mouse window drag/resize & workspace scroll
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- =========================================================================
-- Multimedia & Volume (1% Steps, Capped at 100%, Works While Locked)
-- =========================================================================
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

-- =========================================================================
-- Screenshots (hyprshot saves to ~/Pictures/Screenshots + copies to clipboard)
-- =========================================================================
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m region -z -o " .. shotDir), { description = "Screenshot region (frozen)" })
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m window -z -o " .. shotDir),
  { description = "Screenshot active window" })
hl.bind("CTRL + Print", hl.dsp.exec_cmd("hyprshot -m output -m active -o " .. shotDir),
  { description = "Screenshot active monitor" })
hl.bind("ALT + Print",
  hl.dsp.exec_cmd("hyprshot -m region -z --raw | satty --filename - --output-filename " ..
    shotDir .. "/annotated-$(date +%Y%m%d-%H%M%S).png"), { description = "Screenshot region & annotate in Satty" })

-- =========================================================================
-- DarkArch Theme Picker (Walker) & Lockscreen
-- =========================================================================
hl.bind(mainMod .. " + ALT + T", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/DarkArch/bin/darkarch-theme-picker"),
  { description = "DarkArch Theme Picker" })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen (hyprlock)" })
