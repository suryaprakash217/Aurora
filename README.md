# Aurora

**A lightweight, animated Hyprland desktop setup for Arch Linux.**

Aurora is a personal Hyprland + Noctalia configuration built around a simple goal:

> **Beautiful without turning the desktop into a giant preset.**

This repository contains the active configuration from the author's current setup, cleaned of old backups and machine-specific paths so it can be shared and adapted by other Arch Linux users.

## Features

- Hyprland configured with Lua
- Noctalia shell with a glass-style panel
- Bottom bar with workspaces, clock, wallpaper, system monitor, network, brightness, battery and controls
- 3-finger horizontal workspace swipe
- Optional 3-finger vertical Hymission gesture
- Smooth window and workspace animations
- Dwindle layout
- Dynamic Noctalia wallpaper colors
- Clipboard history with `cliphist`
- Screenshot and annotation shortcuts
- Smart browser launcher
- Workspace/window navigation shortcuts
- Picture-in-picture window rules
- Full-opacity rules for common applications
- Minimal, modular configuration

## Repository layout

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
├── .gitignore
├── LICENSE
└── README.md
```

## Requirements

- Arch Linux
- Hyprland
- Wayland session
- Noctalia
- A working audio setup for the media/volume shortcuts
- A touchpad capable of reporting 3-finger gestures for workspace swiping

The configuration is **not hardware-specific**, but individual applications referenced by the keybindings are optional.

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/Aurora.git
cd Aurora
```

Then:

```bash
./install.sh
```

The installer:

1. Installs the required Arch packages.
2. Backs up existing Aurora-managed configuration.
3. Copies the Hyprland configuration.
4. Installs the Noctalia settings.
5. Replaces the portable home-directory placeholder with your actual `$HOME`.
6. Leaves unrelated configuration alone.

After installation, log into Hyprland again.

## Keybindings

### Applications

| Shortcut | Action |
|---|---|
| `Super + Enter` | Terminal |
| `Super + E` | File manager |
| `Super + C` | Code |
| `Super + B` | Browser |
| `Super + D` | Noctalia launcher |
| `Super + L` | Lock screen |
| `Super + T` | Noctalia settings |
| `Super + S` | Steam |
| `Super + M` | Music |
| `Super + P` | Video player |
| `Super + V` | Clipboard history |

### Windows

| Shortcut | Action |
|---|---|
| `Super + Q` | Close |
| `Super + W` | Toggle floating |
| `Super + F` | Fullscreen |
| `Alt + Tab` | Cycle windows |
| `Super + Arrow` | Focus direction |
| `Super + Shift + Arrow` | Resize |
| `Super + Shift + Ctrl + Arrow` | Move/swap |

### Workspaces

| Shortcut | Action |
|---|---|
| `Super + 1..9` | Focus workspace |
| `Super + 0` | Workspace 10 |
| `Super + Shift + 1..0` | Move window to workspace |
| `Super + Ctrl + Left/Right` | Previous/next workspace |
| `Super + Ctrl + Down` | Empty workspace |
| `Super + Ctrl + Alt + Left/Right` | Move window across workspaces |
| `Super + mouse wheel` | Workspace navigation |
| `3-finger horizontal swipe` | Workspace navigation |

### Screenshots

| Shortcut | Action |
|---|---|
| `Super + Print` | Window |
| `Alt + Print` | Monitor |
| `Shift + Print` | Region |
| `Super + A` | Annotate |

### Media

The standard media keys control playback, volume and brightness.

## Noctalia

The included settings are based on the current Aurora configuration:

- Bottom capsule-style bar
- Glass transparency
- Dark theme
- Wallpaper-generated colors
- JetBrainsMono Nerd Font
- Compact launcher
- Clipboard shortcut in Control Center
- Gamer Mode and Warp plugins enabled in the current setup
- Desktop widgets disabled
- Lock-screen login widget enabled

Plugin packages themselves are intentionally **not vendored into this repository**.

## Hymission

The configuration detects Hymission when it is available:

```lua
if hl.plugin and hl.plugin.hymission then
    ...
end
```

This keeps the base configuration usable when Hymission is not installed.

## Customization

The main files are deliberately separated:

- `hypr/keybind.lua` — keyboard shortcuts
- `hypr/inputs.lua` — keyboard, touchpad and gestures
- `hypr/windowrules.lua` — application behavior
- `hypr/animations/default.lua` — animations
- `hypr/themes/theme.lua` — gaps, borders, blur and decoration
- `hypr/noctalia/noctalia-colors.lua` — Hyprland colors derived from Noctalia
- `noctalia/settings.toml` — Noctalia shell configuration

## Important

This is a **configuration repository**, not a complete Arch Linux distribution.

Do not blindly copy every setting into an existing system. Review the package list and configuration before installation, especially if you use another desktop environment, compositor, display manager or shell.

The repository intentionally excludes:

- Old configuration backups
- Personal files
- Game directories
- SSH keys
- Secrets/tokens
- Browser data
- Private wallpapers
- Noctalia's downloaded plugin repositories

## License

MIT. See `LICENSE`.
