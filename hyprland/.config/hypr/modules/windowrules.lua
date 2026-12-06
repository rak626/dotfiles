-- Window and Workspace Rules
-- See https://wiki.hypr.land/Configuring/Window-Rules/

hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize"
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false
    },
    no_focus = true
})

hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true
})

hl.window_rule({
    name = "clipse-float",
    match = { class = "clipse" },
    float = true,
    size = "622x652"
})

hl.window_rule({
    name = "kitty-fullscreen",
    match = { class = "kitty" },
    fullscreen = true
})