#!/usr/bin/env bash
set -e

THEME_NAME="psdk"
THEME_DIR="/usr/share/plymouth/themes/$THEME_NAME"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"

if ! ls "$SRC_DIR"/progress-*.png >/dev/null 2>&1; then
    echo "Error: No progress-*.png frames found. Run ./download-ring.sh first."
    exit 1
fi

echo "==> Installing Plymouth theme: $THEME_NAME"

sudo mkdir -p "$THEME_DIR"
sudo cp "$SRC_DIR/psdk.plymouth" "$THEME_DIR/"
sudo cp "$SRC_DIR/psdk.script" "$THEME_DIR/"
sudo cp "$SRC_DIR/logo.png" "$THEME_DIR/"
sudo cp "$SRC_DIR"/progress-*.png "$THEME_DIR/"

echo "==> Setting as default theme"
sudo plymouth-set-default-theme -R "$THEME_NAME"

echo "==> Done. Reboot to see it in action."
