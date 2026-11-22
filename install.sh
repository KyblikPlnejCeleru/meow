#!/usr/bin/env bash
# meow installer – installs a cat into ~/.local/bin and ~/.local/share/meow
set -euo pipefail

REPO="${MEOW_REPO:-https://github.com/KyblikPlnejCeleru/meow}"
BRANCH="${MEOW_BRANCH:-main}"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/meow"

green=$'\033[38;2;158;206;106m'
blue=$'\033[38;2;122;162;247m'
reset=$'\033[0m'
say()  { printf '%s%s%s\n' "$green" "$*" "$reset"; }
note() { printf '%s%s%s\n' "$blue" "$*" "$reset"; }

# 1) source: local clone or download from GitHub
src="${BASH_SOURCE[0]:-}"
if [ -n "$src" ] && [ -f "$(dirname "$src")/meow" ]; then
    SRC="$(cd "$(dirname "$src")" && pwd)"
    say "Installing from local directory: $SRC"
else
    command -v curl >/dev/null 2>&1 || { echo "Error: curl is required." >&2; exit 1; }
    command -v tar  >/dev/null 2>&1 || { echo "Error: tar is required." >&2; exit 1; }
    TMP="$(mktemp -d)"
    trap 'rm -rf "$TMP"' EXIT
    say "Downloading meow from $REPO ..."
    curl -fsSL "$REPO/archive/refs/heads/$BRANCH.tar.gz" | tar -xz -C "$TMP" --strip-components=1
    SRC="$TMP"
fi

# 2) install
mkdir -p "$BIN_DIR" "$DATA_DIR/cats"
install -m 755 "$SRC/meow" "$BIN_DIR/meow"
cp "$SRC"/cats/*.txt "$DATA_DIR/cats/"
cp "$SRC"/sounds/*.wav "$DATA_DIR/"
if [ -f "$SRC/CREDITS.md" ]; then
    cp "$SRC/CREDITS.md" "$DATA_DIR/CREDITS.txt"
fi

say "Installed:"
printf '  %s\n' "$BIN_DIR/meow"
printf '  %s\n' "$DATA_DIR"

# 3) PATH hint
case ":$PATH:" in
    *":$BIN_DIR:"*) ;;
    *)
        note ""
        note "Note: $BIN_DIR is not in your PATH. Add it with:"
        note "  bash/zsh:  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc"
        note "  fish:      fish_add_path \$HOME/.local/bin"
        ;;
esac

say ""
say "Done! Try:  meow"
