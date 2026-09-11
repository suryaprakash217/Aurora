# Aurora source snapshot

This repository was assembled from the active configuration in the author's
current Arch Linux setup.

Included:
- active Hyprland Lua modules
- active Hyprland scripts
- active Noctalia settings
- Noctalia-derived Hyprland colors
- package requirements inferred from the active configuration

Excluded:
- historical backups
- downloaded plugin repositories
- private/personal files
- machine-specific absolute home paths

## Desktop widgets

Aurora now enables a curated desktop widget layout using Noctalia v5 desktop widgets. It keeps the existing bar, Control Center, launcher, notifications, lock screen and other shell surfaces intact.

The default desktop layout includes:
- analog clock
- MPRIS media player
- animated audio visualizer
- weather + short forecast
- CPU, RAM and GPU gauges
- calendar
- app launcher cards for Steam, Code, Dolphin and the browser

Use `SUPER + G` or `noctalia msg desktop-widgets-toggle-edit` to enter Noctalia's widget editor and reposition/resize the cards. The declarative layout lives in `noctalia/settings.toml`.

## Noctalia settings window

Hyprland now treats `dev.noctalia.Noctalia` as a floating settings window, centered at 1000x700 with a 720x520 minimum and 1500x980 maximum. `persistent_size = true` keeps the user's resized dimensions across future opens. This is intentionally not pinned, so it behaves like the reference floating settings window on the current workspace while the applications underneath remain open.
