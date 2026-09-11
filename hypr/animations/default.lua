hl.config({
    animations = {
        enabled = true,
    },
})

-- =========================================================
-- SMOOTH WINDOW CURVES
-- =========================================================

hl.curve("smooth", {
    type = "bezier",
    points = {
        {0.16, 1.0},
        {0.3, 1.0},
    },
})

hl.curve("smoothOut", {
    type = "bezier",
    points = {
        {0.12, 0.0},
        {0.2, 1.0},
    },
})

-- =========================================================
-- WORKSPACE CURVE
-- Tuned for 3-finger horizontal workspace gestures
-- =========================================================

hl.curve("workspace", {
    type = "bezier",
    points = {
        {0.25, 0.8},
        {0.25, 1.0},
    },
})

-- =========================================================
-- LINEAR
-- =========================================================

hl.curve("linear", {
    type = "bezier",
    points = {
        {0.0, 0.0},
        {1.0, 1.0},
    },
})

-- =========================================================
-- WINDOWS
-- =========================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "smoothOut",
    style = "slide",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 7,
    bezier = "smoothOut",
    style = "slide",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 6,
    bezier = "smooth",
    style = "slide",
})

-- =========================================================
-- BORDER
-- =========================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 2,
    bezier = "linear",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 30,
    bezier = "linear",
    style = "once",
})

-- =========================================================
-- FADE
-- =========================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 8,
    bezier = "smooth",
})

-- =========================================================
-- WORKSPACES
-- =========================================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 5,
    bezier = "workspace",
})
