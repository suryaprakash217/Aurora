#!/usr/bin/env bash
set -euo pipefail

echo "Aurora uninstall"
echo
echo "This will remove the Aurora-managed Hyprland configuration:"
echo "  ~/.config/hypr"
echo "  ~/.local/state/noctalia/settings.toml"
echo
read -r -p "Continue? [y/N] " answer

if [[ ! "${answer}" =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

rm -rf "${HOME}/.config/hypr"
rm -f "${HOME}/.local/state/noctalia/settings.toml"

echo "Aurora configuration removed."
echo
echo "Your previous configuration can be restored from:"
echo "  ~/.local/share/aurora-backups/"
