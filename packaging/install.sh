#!/bin/bash
set -e

APP_NAME="RaviXTerm"
VERSION="1.0.0"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

APPIMAGE="$SCRIPT_DIR/RaviXTerm-v1.0.0-Linux-x86_64.AppImage"
ICON="$SCRIPT_DIR/ravixterm.png"

INSTALL_DIR="$HOME/.local/opt/RaviXTerm"
BIN_DIR="$HOME/.local/bin"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"

echo
echo "=================================================="
echo "        RaviXTerm v${VERSION} Installer"
echo "=================================================="
echo

if [ "$(uname -m)" != "x86_64" ]; then
    echo "ERROR: This release supports x86_64 Linux only."
    echo "Detected architecture: $(uname -m)"
    exit 1
fi

if [ ! -f "$APPIMAGE" ]; then
    echo "ERROR: RaviXTerm AppImage not found."
    exit 1
fi

echo "[1/6] Checking required system commands..."

for cmd in ssh scp; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "WARNING: '$cmd' is not installed."
        echo "Some remote features may not work."
    fi
done

echo "[2/6] Creating installation directories..."

mkdir -p "$INSTALL_DIR"
mkdir -p "$BIN_DIR"
mkdir -p "$DESKTOP_DIR"
mkdir -p "$ICON_DIR"

echo "[3/6] Installing RaviXTerm..."

cp "$APPIMAGE" "$INSTALL_DIR/RaviXTerm.AppImage"
chmod +x "$INSTALL_DIR/RaviXTerm.AppImage"

echo "[4/6] Installing icon..."

if [ -f "$ICON" ]; then
    cp "$ICON" "$ICON_DIR/ravixterm.png"
fi

echo "[5/6] Creating launcher..."

cat > "$BIN_DIR/ravixterm" <<EOF
#!/bin/bash
exec "$INSTALL_DIR/RaviXTerm.AppImage" "\$@"
EOF

chmod +x "$BIN_DIR/ravixterm"

cat > "$DESKTOP_DIR/ravixterm.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=RaviXTerm
GenericName=Remote Terminal
Comment=Advanced Remote Terminal and Board Management Tool
Exec=$BIN_DIR/ravixterm
Icon=ravixterm
Terminal=false
Categories=Development;Network;
StartupNotify=true
EOF

echo "[6/6] Updating desktop database..."

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$DESKTOP_DIR" >/dev/null 2>&1 || true
fi

echo
echo "=================================================="
echo " RaviXTerm v${VERSION} installed successfully"
echo "=================================================="
echo
echo "Application path:"
echo "  $INSTALL_DIR/RaviXTerm.AppImage"
echo
echo "You can now:"
echo "  1. Open RaviXTerm from the Applications menu"
echo "  2. Run: ravixterm"
echo
