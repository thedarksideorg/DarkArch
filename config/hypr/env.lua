-- NVIDIA Wayland & VA-API hardware video decoding
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

-- Native Wayland backends & Electron/Qt/GTK theming hooks
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- XDG session identity
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Cursors (Hyprcursor vector scaling + XCursor fallback for GTK)
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")

-- Qt5 / Qt6 theming via qt6ct/qt5ct
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- Add DarkArch scripts & local wrappers (nmtui) to session PATH
hl.env("PATH",
  os.getenv("HOME") .. "/.local/bin:" .. os.getenv("HOME") .. "/.config/DarkArch/bin:" .. (os.getenv("PATH") or ""))
