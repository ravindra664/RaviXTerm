#!/usr/bin/env bash
set -euo pipefail

VERSION="1.1.0"
NAME="RaviXTerm-v${VERSION}-Linux-x86_64.AppImage"

SOURCE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

APP_DIR="$HOME/.local/opt/RaviXTerm"
BIN_DIR="$HOME/.local/bin"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
DESKTOP_DIR="$DATA_DIR/applications"
ICON_DIR="$DATA_DIR/icons/hicolor/256x256/apps"

echo "Installing RaviXTerm v$VERSION"

if [ "$(id -u)" -eq 0 ]; then
    echo "ERROR: Run this installer as a normal user, without sudo."
    exit 1
fi

if [ "$(uname -s)" != "Linux" ] ||
   [ "$(uname -m)" != "x86_64" ]; then
    echo "ERROR: This package requires Linux x86_64."
    exit 1
fi

if ! getconf GNU_LIBC_VERSION >/dev/null 2>&1; then
    echo "ERROR: A glibc-based Linux distribution is required."
    exit 1
fi

GLIBC="$(getconf GNU_LIBC_VERSION | awk '{print $2}')"

if [ "$(printf '%s\n' 2.31 "$GLIBC" | sort -V | head -n1)" != "2.31" ]; then
    echo "ERROR: glibc 2.31 or newer is required."
    exit 1
fi

for CMD in sha256sum install python3
do
    command -v "$CMD" >/dev/null 2>&1 || {
        echo "ERROR: Missing dependency: $CMD"
        exit 1
    }
done

python3 -c 'import sys; sys.exit(sys.version_info < (3,8))'

(
    cd "$SOURCE"
    sha256sum -c "$NAME.sha256"
)

mkdir -p "$APP_DIR" "$BIN_DIR" "$DESKTOP_DIR" "$ICON_DIR"

if [ -f "$APP_DIR/RaviXTerm.AppImage" ]; then
    echo "Existing installation detected. Upgrading..."
fi

TEMP_IMAGE="$(mktemp "$APP_DIR/.RaviXTerm.XXXXXX")"

install -m 755 "$SOURCE/$NAME" "$TEMP_IMAGE"

mv -fT "$TEMP_IMAGE" "$APP_DIR/RaviXTerm.AppImage"

cat > "$BIN_DIR/ravixterm" <<'LAUNCHER'
#!/usr/bin/env bash
set -e

APP="$HOME/.local/opt/RaviXTerm/RaviXTerm.AppImage"

if [ ! -x "$APP" ]; then
    echo "RaviXTerm installation not found." >&2
    exit 1
fi

# Extraction mode avoids requiring a FUSE mount.
# Set RAVIXTERM_USE_FUSE=1 to use normal mounting.

if [ "${RAVIXTERM_USE_FUSE:-0}" != "1" ]; then
    export APPIMAGE_EXTRACT_AND_RUN=1
fi

exec "$APP" "$@"
LAUNCHER

chmod 755 "$BIN_DIR/ravixterm"

install -m 644 "$SOURCE/ravixterm.png" \
    "$ICON_DIR/ravixterm.png"

install -m 644 "$SOURCE/LICENSE" "$APP_DIR/LICENSE"

install -m 755 "$SOURCE/uninstall.sh" \
    "$APP_DIR/uninstall.sh"

python3 - "$BIN_DIR/ravixterm" "$DESKTOP_DIR/ravixterm.desktop" <<'PY'
import sys
from pathlib import Path

launcher = sys.argv[1]
target = Path(sys.argv[2])

launcher = launcher.replace("%", "%%")
launcher = "".join(
    "\\" + c if c in '\\`"$' else c
    for c in launcher
)
launcher = launcher.replace("\\", "\\\\")

target.write_text(
    "[Desktop Entry]\n"
    "Type=Application\n"
    "Name=RaviXTerm\n"
    "Comment=Developer Operations Terminal\n"
    f'Exec="{launcher}"\n'
    "Icon=ravixterm\n"
    "Terminal=false\n"
    "Categories=System;TerminalEmulator;\n"
    "StartupNotify=true\n"
    "StartupWMClass=RaviXTerm\n"
    "Keywords=terminal;shell;ssh;embedded;developer;\n"
)
PY

printf '%s\n' "$VERSION" > "$APP_DIR/VERSION"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$DESKTOP_DIR" || true
fi

echo
echo "=========================================="
echo "RaviXTerm v$VERSION installed successfully"
echo "=========================================="
echo "Launch: $BIN_DIR/ravixterm"
echo "Application menu: RaviXTerm"
echo "Existing settings and profiles preserved."

for CMD in ssh scp rsync tar cksum sha256sum
do
    if ! command -v "$CMD" >/dev/null 2>&1; then
        echo "WARNING: Some features require $CMD"
    fi
done
