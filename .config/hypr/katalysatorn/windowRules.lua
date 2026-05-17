local supressMaximiseRule = hl.window_rule({
    name = "supress-maximise-events",
    match = { class = ".*" },
    supress_event = "maximise"
})
supressMaximiseRule:set_enabled(true)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})
