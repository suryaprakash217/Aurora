#!/usr/bin/env bash
set -euo pipefail

usage() {
    cat <<'EOF'
Aurora uninstaller

Usage:
  ./uninstall.sh [OPTIONS]

Options:
  -h, --help    Show this help message
EOF
}

for arg in "$@"; do
    case "$arg" in
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Unknown option: $arg"
            echo
            usage
            exit 2
            ;;
    esac
done

echo "Aurora uninstall"
echo

if [[ ! -e "${HOME}/.config/hypr" &&
      ! -f "${HOME}/.local/state/noctalia/settings.toml" ]]; then
    echo "Aurora configuration is not installed."
    exit 0
fi

echo "This will remove the Aurora-managed configuration:"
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

echo
echo "Aurora configuration removed."
echo
echo "Previous configurations can be restored from:"
echo "  ~/.local/share/aurora-backups/"
