hl.config({
    input = {
        kb_layout = "us",
        kb_options = "",
        numlock_by_default = true,

        repeat_delay = 250,
        repeat_rate = 35,
        accel_profile = "flat",

        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            clickfinger_behavior = true,
            scroll_factor = 0.5,
        },

        special_fallthrough = true,
        follow_mouse = 1,
    },

    gestures = {
        workspace_swipe_invert = true,
        workspace_swipe_distance = 300,
        workspace_swipe_cancel_ratio = 0.15,
        workspace_swipe_min_speed_to_force = 20,
        workspace_swipe_forever = true,

        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,

        workspace_swipe_create_new = false,
        workspace_swipe_use_r = false,
    },
})


-- =========================================================
-- 3-FINGER HORIZONTAL
-- Keep your working workspace swipe exactly as it is.
-- =========================================================

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})


-- =========================================================
-- HYM﻿ISSION
--
-- Hymission is loaded after the initial Hyprland config pass.
-- On the first pass this condition is false, so there is no
-- startup error.
--
-- After hyprpm reloads the plugin, startup.lua performs a
-- second Hyprland reload and this block becomes available.
-- =========================================================

if hl.plugin and hl.plugin.hymission then
    hl.plugin.hymission.gesture({
        fingers = 3,
        direction = "vertical",
        action = "toggle",
        args = "forceall",
    })
end
