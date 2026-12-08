#!/usr/bin/env bash
set -e

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
TMP_DIR="$(mktemp -d)"

echo "==> Downloading abstract_ring frames..."
git clone --depth 1 https://github.com/adi1090x/plymouth-themes.git "$TMP_DIR/repo"
cp "$TMP_DIR/repo/pack_1/abstract_ring"/progress-*.png "$SRC_DIR/"
rm -rf "$TMP_DIR"

echo "==> Downloaded $(ls "$SRC_DIR"/progress-*.png | wc -l) frames into $SRC_DIR"
