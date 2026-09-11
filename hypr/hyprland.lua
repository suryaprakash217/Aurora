local config_dir = (os.getenv("HOME") or "") .. "/.config/hypr"

package.path = table.concat({
    config_dir .. "/?.lua",
    config_dir .. "/?/init.lua",
    package.path,
}, ";")


-- =========================================================
-- CLEAR CACHED MODULES ON RELOAD
-- =========================================================

for _, mod in ipairs({
    "monitors",
    "inputs",
    "keybind",
    "windowrules",
    "animations",
    "themes.theme",
}) do
    package.loaded[mod] = nil
end


-- =========================================================
-- HYPRPM PERMISSION
--
-- Required so hyprpm can load Hymission.
-- Permission changes take effect after a full Hyprland
-- restart, not a simple hyprctl reload.
-- =========================================================

hl.permission(
    "/usr/(bin|local/bin)/hyprpm",
    "plugin",
    "allow"
)


-- =========================================================
-- LOAD CONFIG MODULES
-- =========================================================

require("monitors")
require("startup")
require("inputs")
require("keybind")
require("windowrules")
require("animations")
require("themes.theme")


-- =========================================================
-- MAIN HYPRLAND CONFIGURATION
-- =========================================================

local colors = require("noctalia.noctalia-colors")

hl.config({
    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        vrr = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        anr_missed_pings = 5,
        allow_session_lock_restore = true,
    },

    xwayland = {
        force_zero_scaling = true,
    },

    general = {
        col = colors.general.col,

        snap = {
            enabled = true,
        },
    },

    group = colors.group,
})
