-- UWSM Autostart
-- When using UWSM, most background services should be managed via systemd units
-- Use 'uwsm app -- <cmd>' for one-off background apps

hl.on("hyprland.start", function()
    hl.exec_cmd("uwsm app -- waybar")
    hl.exec_cmd("uwsm app -- hyprsunset")

    -- Essential utilities
    hl.exec_cmd("uwsm app -- wl-paste --type text --watch cliphist store")
    hl.exec_cmd("uwsm app -- wl-paste --type image --watch cliphist store")
    hl.exec_cmd("uwsm app -- swayosd-server")
    hl.exec_cmd("uwsm app -- hyprpaper")
    hl.exec_cmd("uwsm app -- mako")

    -- Welcome notification
    hl.exec_cmd('notify-send "Hyprland (UWSM)" "Session initialized successfully"')
end)