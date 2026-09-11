-- =========================================================
-- FLOATING WINDOWS
-- =========================================================

hl.window_rule({
    match = { class = "^org\\.pulseaudio\\.pavucontrol$" },
    float = true
})

hl.window_rule({
    match = { class = "^dev\\.noctalia\\.Noctalia$" },
    float = true,
    size = "750 750"	
})

hl.window_rule({
    match = { class = "^de\\.haeckerfelix\\.Shortwave$" },
    float = true
})

hl.window_rule({
    match = { class = "^com\\.github\\.iwalton3\\.jellyfin-media-player$" },
    float = true
})

hl.window_rule({
    match = { class = "^Signal$" },
    float = true
})

hl.window_rule({
    match = { class = "^com\\.github\\.rafostar\\.Clapper$" },
    float = true
})

hl.window_rule({
    match = { class = "^app\\.drey\\.Warp$" },
    float = true
})

hl.window_rule({
    match = { class = "^net\\.davidotek\\.pupgui2$" },
    float = true
})

hl.window_rule({
    match = { class = "^yad$" },
    float = true
})

hl.window_rule({
    match = { class = "^eog$" },
    float = true
})

hl.window_rule({
    match = { class = "^io\\.github\\.alainm23\\.planify$" },
    float = true
})

hl.window_rule({
    match = { class = "^io\\.gitlab\\.theevilskeleton\\.Upscaler$" },
    float = true
})

hl.window_rule({
    match = { class = "^com\\.github\\.unrud\\.VideoDownloader$" },
    float = true
})

hl.window_rule({
    match = { class = "^io\\.gitlab\\.adhami3310\\.Impression$" },
    float = true
})

hl.window_rule({
    match = { class = "^io\\.missioncenter\\.MissionCenter$" },
    float = true
})


-- =========================================================
-- IDLE INHIBIT
-- =========================================================

hl.window_rule({
    match = { class = "^(.*celluloid.*|.*mpv.*|.*vlc.*)$" },
    idle_inhibit = "fullscreen"
})

hl.window_rule({
    match = { class = "^.*[Ss]potify.*$" },
    idle_inhibit = "fullscreen"
})

hl.window_rule({
    match = {
        class = "^(.*LibreWolf.*|.*floorp.*|.*brave-browser.*|.*firefox.*|.*chromium.*|.*zen.*|.*vivaldi.*)$"
    },
    idle_inhibit = "fullscreen"
})


-- =========================================================
-- PICTURE IN PICTURE
-- =========================================================

hl.window_rule({
    match = {
        title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture).*$"
    },
    tag = "picture-in-picture"
})

hl.window_rule({
    match = { tag = "picture-in-picture" },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
    move = "73% 72%",
    size = "25% 25%"
})


-- =========================================================
-- FULL OPACITY APPLICATIONS
-- These stay completely opaque while other windows
-- can use the inactive opacity from your theme.
-- =========================================================

local opaque_apps = {
    "^firefox$",
    "^brave-browser$",
    "^code-oss$",
    "^[Cc]ode$",
    "^code-url-handler$",
    "^code-insiders-url-handler$",

    "^kitty$",
    "^foot$",

    "^org\\.kde\\.dolphin$",
    "^org\\.kde\\.ark$",

    "^nwg-look$",
    "^qt5ct$",
    "^qt6ct$",
    "^extsource$",
    "^kvantummanager$",

    "^org\\.pulseaudio\\.pavucontrol$",
    "^blueman-manager$",
    "^nm-applet$",
    "^nm-connection-editor$",

    "^org\\.kde\\.polkit-kde-authentication-agent-1$",
    "^polkit-gnome-authentication-agent-1$",

    "^org\\.freedesktop\\.impl\\.portal\\.desktop\\.gtk$",
    "^org\\.freedesktop\\.impl\\.portal\\.desktop\\.hyprland$",

    "^[Ss]team$",
    "^steamwebhelper$",

    "^[Ss]potify$",

    "^com\\.github\\.rafostar\\.Clapper$",
    "^com\\.github\\.tchx84\\.Flatseal$",
    "^hu\\.kramo\\.Cartridges$",

    "^com\\.obsproject\\.Studio$",
    "^gnome-boxes$",

    "^vesktop$",
    "^discord$",
    "^WebCord$",
    "^ArmCord$",

    "^app\\.drey\\.Warp$",
    "^net\\.davidotek\\.pupgui2$",
    "^yad$",
    "^Signal$",

    "^io\\.github\\.alainm23\\.planify$",
    "^io\\.gitlab\\.theevilskeleton\\.Upscaler$",
    "^com\\.github\\.unrud\\.VideoDownloader$",
    "^io\\.gitlab\\.adhami3310\\.Impression$",
    "^io\\.missioncenter\\.MissionCenter$",
    "^io\\.github\\.flattool\\.Warehouse$"
}

for _, app in ipairs(opaque_apps) do
    hl.window_rule({
        match = { class = app },
        opacity = 1.0
    })
end


-- Spotify startup windows
hl.window_rule({
    match = { initial_title = "^Spotify Free$" },
    opacity = 1.0
})

hl.window_rule({
    match = { initial_title = "^Spotify Premium$" },
    opacity = 1.0
})


-- =========================================================
-- MISC
-- =========================================================

hl.window_rule({
    match = {
        class = "^.*jetbrains.*$",
        title = "^win[0-9]+$"
    },
    no_initial_focus = true
})
