#!/usr/bin/env bash
set -euo pipefail

APP_DIR="$HOME/.local/opt/RaviXTerm"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"

if [ "$(id -u)" -eq 0 ]; then
    echo "ERROR: Do not run with sudo."
    exit 1
fi

rm -f -- "$HOME/.local/bin/ravixterm"
rm -f -- "$DATA_DIR/applications/ravixterm.desktop"
rm -f -- "$DATA_DIR/icons/hicolor/256x256/apps/ravixterm.png"

rm -f -- "$APP_DIR/RaviXTerm.AppImage"
rm -f -- "$APP_DIR/VERSION"
rm -f -- "$APP_DIR/LICENSE"
rm -f -- "$APP_DIR/uninstall.sh"

rmdir "$APP_DIR" 2>/dev/null || true

echo "RaviXTerm uninstalled successfully."
echo "SSH profiles and user settings preserved."
