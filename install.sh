#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${HOME}/.local/share/aurora-backups/$(date +%Y%m%d-%H%M%S)"

if [[ ! -f /etc/arch-release ]]; then
    echo "Aurora currently targets Arch Linux."
    exit 1
fi

echo "==> Installing Aurora dependencies..."
sudo pacman -S --needed - < "${REPO_DIR}/packages/packages.txt"

echo "==> Creating backup at:"
echo "    ${BACKUP_DIR}"
mkdir -p "${BACKUP_DIR}"

backup_if_exists() {
    local path="$1"
    if [[ -e "${HOME}/${path}" ]]; then
        mkdir -p "${BACKUP_DIR}/$(dirname "${path}")"
        cp -a "${HOME}/${path}" "${BACKUP_DIR}/${path}"
    fi
}

backup_if_exists ".config/hypr"
backup_if_exists ".local/state/noctalia/settings.toml"

echo "==> Installing Hyprland configuration..."
mkdir -p "${HOME}/.config"
rm -rf "${HOME}/.config/hypr"
cp -a "${REPO_DIR}/hypr" "${HOME}/.config/hypr"

echo "==> Installing Noctalia configuration..."
mkdir -p "${HOME}/.local/state/noctalia"
sed "s|__AURORA_HOME__|${HOME}|g" \
    "${REPO_DIR}/noctalia/settings.toml" \
    > "${HOME}/.local/state/noctalia/settings.toml"

echo "==> Fixing script permissions..."
chmod +x "${HOME}/.config/hypr/Scripts/"*.sh
chmod +x "${HOME}/.config/hypr/scripts/"*.sh

echo
echo "Aurora installed."
echo "Backup: ${BACKUP_DIR}"
echo
echo "Log into Hyprland again to apply the complete configuration."
