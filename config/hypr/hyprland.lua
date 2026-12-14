-- DarkArch Modular Hyprland Entry Point
-- 1. Core behavior & baseline defaults
require("env")
require("permissions")
require("monitors")
require("input")
require("appearance")
require("animations")
require("windowrules")
require("keybinds")

-- 2. Active DarkArch theme overrides (loaded last so theme values win; safe before Wave 2)
pcall(dofile, os.getenv("HOME") .. "/.config/DarkArch/current/hypr.lua")

-- 3. Start core session daemons once on launch
hl.on("hyprland.start", function()
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("elephant")
  hl.exec_cmd("walker --gapplication-service")
  hl.exec_cmd("hyprpaper")
end)
