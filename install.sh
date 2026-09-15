#!/bin/bash
set -e

APP_NAME="RaviXTerm"
VERSION="1.0.0"
ARCH="x86_64"

GITHUB_REPO="ravindra664/RaviXTerm"

APPIMAGE_NAME="RaviXTerm-v${VERSION}-Linux-${ARCH}.AppImage"
DOWNLOAD_URL="https://github.com/${GITHUB_REPO}/releases/download/v${VERSION}/${APPIMAGE_NAME}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

INSTALL_DIR="$HOME/.local/opt/RaviXTerm"
BIN_DIR="$HOME/.local/bin"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"

INSTALLED_APP="$INSTALL_DIR/RaviXTerm.AppImage"
VERSION_FILE="$INSTALL_DIR/VERSION"

echo
echo "=================================================="
echo "        RaviXTerm v${VERSION} Installer"
echo "=================================================="
echo

if [ "$(uname -m)" != "x86_64" ]; then
    echo "ERROR: RaviXTerm v${VERSION} supports x86_64 Linux only."
    echo "Detected architecture: $(uname -m)"
    exit 1
fi

mkdir -p "$INSTALL_DIR"
mkdir -p "$BIN_DIR"
mkdir -p "$DESKTOP_DIR"
mkdir -p "$ICON_DIR"

#
# Do not download again when the same version is already installed.
#
if [ -f "$INSTALLED_APP" ] && \
   [ -f "$VERSION_FILE" ] && \
   [ "$(cat "$VERSION_FILE")" = "$VERSION" ]; then

    echo "[1/6] RaviXTerm v${VERSION} is already installed."
    echo "      Existing AppImage will be reused."

else

    echo "[1/6] Downloading RaviXTerm v${VERSION}..."

    TEMP_APP="/tmp/${APPIMAGE_NAME}"

    if command -v curl >/dev/null 2>&1; then

        curl -fL \
            "$DOWNLOAD_URL" \
            -o "$TEMP_APP"

    elif command -v wget >/dev/null 2>&1; then

        wget \
            "$DOWNLOAD_URL" \
            -O "$TEMP_APP"

    else

        echo
        echo "ERROR: curl or wget is required."
        exit 1

    fi

    if [ ! -s "$TEMP_APP" ]; then
        echo "ERROR: RaviXTerm download failed."
        exit 1
    fi

    cp "$TEMP_APP" "$INSTALLED_APP"
    chmod +x "$INSTALLED_APP"

    echo "$VERSION" > "$VERSION_FILE"

fi

echo "[2/6] Installing RaviXTerm icon..."

if [ -f "$SCRIPT_DIR/assets/ravixterm.png" ]; then
    cp "$SCRIPT_DIR/assets/ravixterm.png" \
       "$ICON_DIR/ravixterm.png"
else
    echo "WARNING: Icon not found."
fi

echo "[3/6] Creating command launcher..."

cat > "$BIN_DIR/ravixterm" <<EOF
#!/bin/bash
exec "$INSTALLED_APP" "\$@"
EOF

chmod +x "$BIN_DIR/ravixterm"

echo "[4/6] Creating Applications menu entry..."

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

echo "[5/6] Checking remote tools..."

for cmd in ssh scp; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "WARNING: '$cmd' is not installed."
    fi
done

echo "[6/6] Updating desktop database..."

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$DESKTOP_DIR" >/dev/null 2>&1 || true
fi

echo
echo "=================================================="
echo " RaviXTerm v${VERSION} installed successfully"
echo "=================================================="
echo
echo "Run:"
echo
echo "  ravixterm"
echo
echo "Or launch RaviXTerm from the Applications menu."
echo
