#!/bin/bash
set -e

INSTALL_DIR="$HOME/.local/opt/RaviXTerm"
BIN_FILE="$HOME/.local/bin/ravixterm"
DESKTOP_FILE="$HOME/.local/share/applications/ravixterm.desktop"
ICON_FILE="$HOME/.local/share/icons/hicolor/256x256/apps/ravixterm.png"

echo
echo "RaviXTerm Uninstaller"
echo

rm -rf "$INSTALL_DIR"
rm -f "$BIN_FILE"
rm -f "$DESKTOP_FILE"
rm -f "$ICON_FILE"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true
fi

echo
echo "RaviXTerm has been uninstalled."
echo
echo "User settings were preserved."
echo
