#!/usr/bin/env bash
# meow uninstaller
set -euo pipefail

BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/meow"

rm -f "$BIN_DIR/meow"
rm -rf "$DATA_DIR"

echo "meow removed."
