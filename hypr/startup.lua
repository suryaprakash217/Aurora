local env = {
    "XDG_CURRENT_DESKTOP,Hyprland",
    "XDG_SESSION_TYPE,wayland",
    "QT_QPA_PLATFORMTHEME,qt6ct",
    "QT_AUTO_SCREEN_SCALE_FACTOR,1",
    "QT_WAYLAND_DISABLE_WINDOWDECORATION,1",
    "ELECTRON_OZONE_PLATFORM_HINT,wayland",
}

local exec_once = {
    "gnome-keyring-daemon --start --components=secrets",
    "wl-clip-persist --clipboard regular",
    "sh -c 'sleep 3 && easyeffects --gapplication-service'",
}

for _, item in ipairs(env) do
    local key, value = item:match("^([^,]+),(.+)$")

    if key and value then
        hl.env(key, value)
    end
end

hl.on("hyprland.start", function()
    -- Load all plugins managed by hyprpm.
    hl.exec_cmd("hyprpm reload")

    for _, cmd in ipairs(exec_once) do
        hl.exec_cmd(cmd)
    end

    -- Reload Hyprland after hyprpm has loaded Hymission.
    -- The second config pass then sees hl.plugin.hymission.
    hl.exec_cmd([[bash -lc 'sleep 3; hyprctl reload']])
end)

return true
