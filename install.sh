#!/usr/bin/env bash
set -e

THEME_NAME="psdk"
THEME_DIR="/usr/share/plymouth/themes/$THEME_NAME"

echo "==> Installing Plymouth theme: $THEME_NAME"

sudo mkdir -p "$THEME_DIR"
sudo cp "$(dirname "$0")/psdk.plymouth" "$THEME_DIR/"
sudo cp "$(dirname "$0")/logo.png" "$THEME_DIR/"

echo "==> Setting as default theme"
sudo plymouth-set-default-theme -R "$THEME_NAME"

echo "==> Done. Theme installed and initramfs rebuilt."
echo "Reboot to see it in action."
