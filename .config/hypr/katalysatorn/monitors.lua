-- Xiaomi Corporation Mi monitor 5505610094638
hl.monitor({
    output = "desc:Xiaomi Corporation Mi monitor 5505610094638",
    mode = "preferred",
    -- mode = "3440x1440@180", - Will try above first to see if it auto-picks correctly
})

hl.workspace_rule({
    workspace = "1",
    monitor = "desc:Xiaomi Corporation Mi monitor 5505610094638",
    default = true
})

hl.config({
    misc = {
        vrr = 1
    }
})

-- Lenovo Group Limited LEN T22i-10 V5R92476
hl.monitor({
    output = "desc:Lenovo Group Limited LEN T22i-10 V5R92476",
    mode = "preferred",
    transform = 3,
    position = "auto-left"
})

hl.workspace_rule({
    workspace = "10",
    monitor = "desc:Lenovo Group Limited LEN T22i-10 V5R92476",
    default = true
})

-- Catchall for any other monitors
hl.monitor({
    output = "",
    -- Below might not be required as they are the default settings
    -- mode = "preferred",
    -- position = "auto",
    -- scale = 1
})
