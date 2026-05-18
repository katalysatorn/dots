require("katalysatorn.programs")

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd(Bar)
end)

hl.on("workspace.created", function()
    local w = hl.get_active_workspace()

    if w == 1 then
        hl.exec_cmd(Browser)
    elseif w == 2 then
        hl.exec_cmd(Terminal)
    end
end)
