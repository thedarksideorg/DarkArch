-- =========================================================================
-- DarkArch Monitor Configuration (Portable / Hardware-Agnostic)
-- =========================================================================
-- Machine-specific monitor rules live in an untracked local override file:
--   ~/.config/hypr/monitors-local.lua
--
-- If you want to pin a specific resolution, refresh rate, scale, VRR, or HDR:
--   1. List all connected outputs, descriptions, and supported modes:
--        hyprctl monitors all
--   2. Copy the example block below into ~/.config/hypr/monitors-local.lua
--      and fill in your exact `output` (port name like "DP-1" or "desc:...")
--      and `mode` from `hyprctl monitors all`.
--
-- Example ~/.config/hypr/monitors-local.lua:
--   hl.monitor({
--       output = "desc:YOUR MONITOR DESCRIPTION FROM HYPRCTL",
--       mode = "3840x2160@240",
--       position = "0x0",
--       scale = 1.5,
--       bitdepth = 10,          -- Only on 10-bit capable displays
--       vrr = 2,                -- 0 = off, 1 = always, 2 = fullscreen only
--       cm = "hdr",             -- Only on HDR capable displays
--       sdr_min_luminance = 0.005,
--       sdr_max_luminance = 250,
--   })
-- =========================================================================

-- Load machine-local monitor overrides first if present (ignored by Git)
pcall(require, "monitors-local")

-- Generic catch-all rule so any machine or hot-plugged display works cleanly
hl.monitor({
  output = "",
  mode = "preferred",
  position = "auto",
  scale = "auto",
})
