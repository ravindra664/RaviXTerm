#!/usr/bin/env bash
set -euo pipefail
EXPECTED_SHA256="06e6cd6619abeb884dbbf0c943c9c69da5db1f0a9bd107ccf73cfed31d3d8159"
VERSION="1.1.0"
PACKAGE="RaviXTerm-v${VERSION}-Installer"
ARCHIVE="$PACKAGE.tar.gz"

URL="https://github.com/ravindra664/RaviXTerm/releases/download/v${VERSION}/${ARCHIVE}"

if [ "$(id -u)" -eq 0 ]; then
    echo "ERROR: Run without sudo."
    exit 1
fi

if [ "$(uname -s)" != "Linux" ] ||
   [ "$(uname -m)" != "x86_64" ]; then
    echo "ERROR: Linux x86_64 required."
    exit 1
fi

for CMD in curl tar sha256sum python3
do
    command -v "$CMD" >/dev/null 2>&1 || {
        echo "ERROR: Missing dependency: $CMD"
        exit 1
    }
done

TEMP="$(mktemp -d)"
trap 'command rm -rf -- "$TEMP"' EXIT

echo "Downloading RaviXTerm v$VERSION..."

curl --fail --location --silent --show-error \
    --proto '=https' --proto-redir '=https' \
    --retry 3 \
    "$URL" \
    -o "$TEMP/$ARCHIVE"

cd "$TEMP"

printf '%s  %s\n' "$EXPECTED_SHA256" "$ARCHIVE" \
    | sha256sum -c -

tar -xzf "$ARCHIVE"

bash "$TEMP/$PACKAGE/install.sh"
