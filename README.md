# DarkArch

A modular, hardware-agnostic **Arch Linux + Hyprland (Lua) + Quickshell** desktop environment with live global theme hot-swapping.

## Highlights

- **Auto-Detecting GPU Environment (`env.lua`):** Inspects `/sys/class/drm` at startup to configure NVIDIA, AMD (APU/dGPU), Intel, or hybrid laptops without manual edits.
- **Global Theme Engine (`darkarch-theme`):** Live-swaps Hyprland, Kitty, Quickshell, Walker, GTK3/GTK4, Qt5/Qt6, LazyVim, Yazi, `btop`, `nmtui`, `hyprpaper`, `hyprlock`, and 3-tier auto-converting Hyprcursor packs across four Tokyo Night variants (`tokyo-night`, `tokyo-storm`, `tokyo-moon`, `tokyo-day`).
- **Dual-Mode Quickshell Shell:** Per-theme `pills` or `full` top bar (middle-click clock to toggle live), live CPU/RAM/GPU/VRAM/network/battery telemetry, 240Hz PipeWire Volume OSD, and a native `org.freedesktop.Notifications` daemon.
- **Copy-Based Deployment:** Copies configurations cleanly into `$HOME` so your live desktop never breaks if the cloned repository is moved or deleted.

## Repository Layout

- `config/hypr/` — Modular Hyprland Lua configuration (`monitors-local.lua` is `.gitignore`d for per-machine displays)
- `config/kitty/` — Frosted-glass 240Hz Kitty terminal configuration
- `config/quickshell/` — QML top bar, telemetry singletons, PipeWire OSD, and notification daemon
- `config/DarkArch/bin/` — Theme switcher, picker, stats collector, and helper scripts
- `config/DarkArch/themes/` — Theme manifests, templates, and wallpapers
- `local/bin/` — User-level wrappers (`nmtui`)
- `shell/` — Portable Zsh configuration

## Usage

*(Interactive TUI installer `darkarch-install.sh` coming in the next commit.)*
