# Aurora V1 source snapshot

This repository contains the current Aurora V1 desktop configuration for Arch Linux.

Aurora is built around Hyprland and Noctalia, with a focus on a cohesive visual identity, smooth interaction, and a lightweight desktop experience.

## Included

* Hyprland Lua configuration
* Hyprland animations, themes, inputs, keybindings, and window rules
* Aurora utility scripts
* Noctalia shell configuration
* Noctalia-derived Hyprland colors
* Wallpaper automation and wallpaper-driven theming
* Optional desktop widget configuration
* Noctalia lock-screen configuration
* Package requirements used by the configuration

## Excluded

* Historical configuration backups
* Downloaded plugin repositories
* Private or personal files
* Secrets, tokens, and credentials
* Machine-specific absolute home paths
* Runtime-generated Noctalia state

## Desktop widgets

Aurora V1 includes an optional Noctalia desktop widget surface. Widgets are not required for the core Aurora experience.

The repository contains an optional curated Aurora widget layout, including:

* Analog clock
* Media player
* Audio visualizer
* Weather and forecast
* CPU, RAM, and GPU monitoring
* Calendar
* Application launchers

The widget configuration is stored in:

```text
noctalia/settings.toml
```

The desktop widget layout is intentionally kept separate from Aurora's core shell surfaces and can be disabled without affecting the main desktop experience.

## Noctalia settings window

Aurora treats the Noctalia settings application as a floating window:

```text
Class: dev.noctalia.Noctalia
Size: 750 × 750
```

It is intentionally not pinned, allowing the rest of the desktop to remain visible behind it.

## Wallpaper and theming

Aurora uses Noctalia's wallpaper system for its visual identity.

The configuration supports:

* A dedicated wallpaper directory
* Per-monitor wallpaper directories
* Wallpaper transitions at startup
* Automatic wallpaper rotation
* Wallpaper-derived colors
* A vibrant wallpaper color scheme

The repository uses the portable placeholder:

```text
__AURORA_HOME__
```

The installer replaces this with the installing user's home directory.

Runtime wallpaper state is managed by Noctalia and is not treated as part of Aurora's source history.

## Plugins

Aurora currently integrates with:

* Warp
* Gamer Mode
* Optional Hymission integration

Plugin repositories themselves are not bundled into Aurora.

Hymission is detected conditionally, so the base Aurora configuration remains functional when the plugin is unavailable.

## Current V1 structure

```text
Aurora/
├── hypr/
│   ├── hyprland.lua
│   ├── inputs.lua
│   ├── keybind.lua
│   ├── monitors.lua
│   ├── startup.lua
│   ├── windowrules.lua
│   ├── animations.lua
│   ├── animations/
│   │   └── default.lua
│   ├── noctalia/
│   │   └── noctalia-colors.lua
│   ├── themes/
│   │   └── theme.lua
│   ├── Scripts/
│   │   ├── browser-launcher.sh
│   │   └── workspace.sh
│   └── scripts/
│       └── show-desktop.sh
├── noctalia/
│   └── settings.toml
├── packages/
│   └── packages.txt
├── install.sh
├── uninstall.sh
├── .gitignore
├── LICENSE
├── AURORA.md
└── README.md
```

## V1 principle

Aurora V1 is intended to remain:

> **Beautiful, lightweight, responsive, and broadly usable.**

The project favors a modular configuration over a large all-in-one preset.
