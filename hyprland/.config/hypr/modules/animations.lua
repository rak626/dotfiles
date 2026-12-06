-- Animations
-- https://wiki.hypr.land/Configuring/Variables/#animations

hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("fluent_out",   { type = "bezier", points = { {0.1, 1},  {0, 1}     } })

hl.animation({ leaf = "windows",     enabled = true,  speed = 3,  bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "windowsIn",   enabled = true,  speed = 3,  bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",  enabled = true,  speed = 3,  bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "fade",        enabled = true,  speed = 3,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true,  speed = 3,  bezier = "fluent_out",   style = "slide" })
hl.animation({ leaf = "border",      enabled = true,  speed = 3,  bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = false, speed = 10, bezier = "default" })