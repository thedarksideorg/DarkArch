-- Showcase: Sleek damped Bezier slides (overrides Wave 1 spring bounce)
hl.curve("moonSilk", { type = "bezier", points = { { 0.22, 1.0 }, { 0.36, 1.0 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, bezier = "moonSilk", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "moonSilk", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "moonSilk" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "moonSilk", style = "slidevert" })
