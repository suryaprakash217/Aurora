# Aurora

**A lightweight, animated Wayland desktop experience built with Hyprland and Noctalia.**

Aurora V1 is a carefully composed Arch Linux desktop configuration focused on three things:

> **Beautiful enough to feel distinctive. Lightweight enough to stay fast. Simple enough to understand.**

Aurora is not a giant preset or a complete Linux distribution. It is a modular desktop experience built from focused components, with its own visual language, interaction model, animations, shell layout, gestures, and automation.

## Why Aurora

Aurora is designed around a simple principle:

**the desktop should feel intentional.**

Instead of collecting dozens of unrelated effects and applications, Aurora combines a small set of well-integrated components into one coherent experience.

V1 combines:

* Hyprland for the compositor and window management
* Noctalia for the desktop shell
* Wallpaper-driven theming
* Glass-style shell surfaces
* Smooth window and workspace animations
* Touchpad workspace gestures
* Mission Control-style overview when Hymission is available
* Optional curated desktop widgets
* Modular Lua configuration
* Portable installation and automatic backups

## Features

### Desktop experience

* Dark, wallpaper-reactive visual system
* Vibrant wallpaper-derived colors
* Glass-style Noctalia panel
* Capsule-style bottom bar
* JetBrainsMono Nerd Font
* Smooth window, border, fade, and workspace animations
* Dwindle window layout
* Floating Noctalia settings window
* Picture-in-picture window handling

### Shell

The Aurora shell uses Noctalia for:

* Launcher
* Control Center
* Notifications
* Workspace display
* Clock
* Wallpaper controls
* System monitoring
* Network
* Brightness
* Battery
* Session controls
* Audio visualization
* Clipboard access
* Lock screen

Aurora includes an optional curated Noctalia desktop-widget layout with:

* Analog clock
* Media player
* Audio visualizer
* Weather and forecast
* CPU, RAM, and GPU monitoring
* Calendar
* Application launchers

The widget system is optional, configurable through Noctalia, and kept separate from Aurora's core shell experience.

### Interaction

Aurora provides:

* 3-finger horizontal workspace switching
* 3-finger vertical Mission Control-style overview when Hymission is available
* Super-key workspace navigation
* Mouse workspace navigation
* Directional window focus
* Window moving and resizing
* Floating window control
* Fullscreen control
* Alt+Tab window cycling
* Smart browser detection

### Media and utilities

* Clipboard history with `cliphist`
* Wayland clipboard integration
* Screenshot capture
* Region capture
* Monitor capture
* Window capture
* Screenshot annotation with Satty
* Media-key playback controls
* Volume controls
* Brightness controls

## Repository structure

```text
Aurora/
├── hypr/
│   ├── hyprland.lua
│   ├── inputs.lua
│   ├── keybind.lua
│   ├── monitors.lua
│   ├── windowrules.lua
│   ├── startup.lua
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
├── AURORA.md
├── LICENSE
├── .gitignore
└── README.md
```

## Requirements

Aurora V1 currently targets:

* Arch Linux
* Wayland
* Hyprland
* Noctalia

The configuration is designed to avoid hardware-specific Hyprland settings.

Some application commands are configurable in the Hyprland keybinding configuration, while the default V1 configuration references the applications listed above.

## Installation

Clone the repository:

```bash
git clone https://github.com/suryaprakash217/Aurora.git
cd Aurora
```

Then run:

```bash
./install.sh
```

The installer:

1. Verifies that the system is Arch Linux.
2. Installs Aurora's declared dependencies.
3. Detects an existing Aurora-managed configuration.
4. Requests confirmation before replacing an existing configuration.
5. Creates a timestamped backup.
6. Installs the Hyprland configuration.
7. Installs the portable Noctalia configuration.
8. Restores executable permissions on Aurora scripts.

The installer uses `__AURORA_HOME__` as a portable home-directory placeholder and replaces it with the installing user's home directory.

### Safety

Aurora backs up existing managed configuration before replacing it.

Backups are stored under:

```text
~/.local/share/aurora-backups/
```

Use:

```bash
./install.sh --help
```

or:

```bash
./uninstall.sh --help
```

for command information.

## Keybindings

### Applications

| Shortcut        | Action            |
| --------------- | ----------------- |
| `Super + Enter` | Terminal          |
| `Super + E`     | File manager      |
| `Super + C`     | Code editor       |
| `Super + B`     | Browser           |
| `Super + D`     | Launcher          |
| `Super + L`     | Lock screen       |
| `Super + T`     | Noctalia settings |
| `Super + S`     | Steam             |
| `Super + M`     | Music player      |
| `Super + P`     | Video player      |
| `Super + V`     | Clipboard history |

### Windows

| Shortcut                       | Action            |
| ------------------------------ | ----------------- |
| `Super + Q`                    | Close window      |
| `Super + W`                    | Toggle floating   |
| `Super + F`                    | Toggle fullscreen |
| `Alt + Tab`                    | Cycle windows     |
| `Super + Arrow`                | Focus direction   |
| `Super + Shift + Arrow`        | Resize            |
| `Super + Shift + Ctrl + Arrow` | Move or swap      |

### Workspaces

| Shortcut                          | Action                        |
| --------------------------------- | ----------------------------- |
| `Super + 1..9`                    | Focus workspace               |
| `Super + 0`                       | Focus workspace 10            |
| `Super + Shift + 1..0`            | Move window to workspace      |
| `Super + Ctrl + Left/Right`       | Previous/next workspace       |
| `Super + Ctrl + Down`             | Focus an empty workspace      |
| `Super + Ctrl + Alt + Left/Right` | Move window across workspaces |
| `Super + Mouse Wheel`             | Workspace navigation          |
| `3-finger horizontal swipe`       | Workspace navigation          |

### Screenshots

| Shortcut        | Action              |
| --------------- | ------------------- |
| `Super + Print` | Window screenshot   |
| `Alt + Print`   | Monitor screenshot  |
| `Shift + Print` | Region screenshot   |
| `Super + A`     | Annotate screenshot |

### Media

Standard media keys control playback, volume, mute, and brightness.

## Noctalia

Aurora V1 uses Noctalia as its shell.

The current Aurora configuration includes:

* Bottom capsule-style panel
* Glass transparency
* Wallpaper-generated colors
* Dark theme
* Vibrant wallpaper color scheme
* Wallpaper automation
* Desktop widgets
* Compact launcher
* Clipboard shortcut
* Floating settings window
* Lock-screen login widget
* Warp integration
* Gamer Mode integration

Aurora does not vendor downloaded Noctalia plugin repositories into the project.

## Hymission

Aurora can use Hymission for a Mission Control-style overview.

The configuration detects the plugin conditionally:

```lua
if hl.plugin and hl.plugin.hymission then
    ...
end
```

This keeps the base configuration usable when Hymission is unavailable.

## Customization

Aurora is intentionally modular.

The main configuration areas are:

| File                                | Purpose                               |
| ----------------------------------- | ------------------------------------- |
| `hypr/keybind.lua`                  | Keyboard shortcuts                    |
| `hypr/inputs.lua`                   | Keyboard, touchpad, and gestures      |
| `hypr/windowrules.lua`              | Application behavior                  |
| `hypr/animations/default.lua`       | Animations                            |
| `hypr/themes/theme.lua`             | Gaps, borders, blur, and decoration   |
| `hypr/noctalia/noctalia-colors.lua` | Hyprland colors derived from Noctalia |
| `noctalia/settings.toml`            | Noctalia shell configuration          |

## Philosophy

Aurora V1 follows four principles:

> **Beautiful.**
> **Lightweight.**
> **Responsive.**
> **Broadly usable.**

Aurora aims to scale from modest hardware to modern systems without becoming a collection of unnecessary background services, packages, or visual effects.

## What Aurora is not

Aurora is **not**:

* A complete Linux distribution
* A replacement for Arch Linux
* A giant all-in-one rice
* A collection of every available desktop tweak
* A bundled collection of personal files or applications

It is a focused desktop configuration designed to be understandable, customizable, and reproducible.

## License

MIT. See `LICENSE`.
