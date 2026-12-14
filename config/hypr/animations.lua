-- Custom physics spring & Bezier curves
hl.curve("springPop", { type = "spring", mass = 1, stiffness = 220, damping = 20 })
hl.curve("springMove", { type = "spring", mass = 1, stiffness = 180, damping = 18 })
hl.curve("smoothOut", { type = "bezier", points = { { 0.16, 1.0 }, { 0.3, 1.0 } } })
hl.curve("snappySlide", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.02 } } })

hl.config({
  animations = {
    enabled = true,
  },
})

-- Windows: playful spring pop-in, clean fade/shrink out, fluid spring tiling moves
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, spring = "springPop", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "smoothOut", style = "popin 85%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, spring = "springMove" })

-- Fades, borders, layers (Walker / future Quickshell OSD), and workspaces
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "smoothOut" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, spring = "springPop", style = "popin 90%" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2, bezier = "smoothOut", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "snappySlide", style = "slidefade 20%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, bezier = "snappySlide", style = "slidefadevert -20%" })
