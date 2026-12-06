#!/usr/bin/env bash
# meow uninstaller. Removes only the files that install.sh put in place.
#   ./uninstall.sh            keep your own cats, config and stats
#   ./uninstall.sh --purge    also remove ~/.config/meow and ~/.local/state/meow
set -euo pipefail

PREFIX="${PREFIX:-$HOME/.local}"
BIN_DIR="${BIN_DIR:-$PREFIX/bin}"
if [ "$PREFIX" = "$HOME/.local" ]; then
    DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/meow"
else
    DATA_DIR="$PREFIX/share/meow"
fi

if [ -f "$DATA_DIR/MANIFEST" ]; then
    while IFS= read -r f; do rm -f "$f"; done < "$DATA_DIR/MANIFEST"
    rm -f "$DATA_DIR/MANIFEST"
else    # meow 1.x layout
    rm -f "$BIN_DIR/meow" "$DATA_DIR"/meow*.wav "$DATA_DIR/CREDITS.txt"
    for n in classic sitting sleeping two-cats chonky fish heart zzz loaf waving tall peeking; do
        rm -f "$DATA_DIR"/cats/[0-9][0-9]-"$n".txt
    done
fi
rmdir "$DATA_DIR/sounds" "$DATA_DIR/cats" "$DATA_DIR" 2>/dev/null || true
[ -d "$DATA_DIR/cats" ] && echo "Kept your own cats in $DATA_DIR/cats"

if [ "${1:-}" = "--purge" ]; then
    rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/meow" "${XDG_STATE_HOME:-$HOME/.local/state}/meow"
    echo "Removed config and stats."
fi
echo "meow removed."
