#!/usr/bin/env bash
# meow installer.
#   ./install.sh                       install into ~/.local
#   PREFIX=/usr/local ./install.sh     install for all users (run with sudo)
# Your own cats (~/.config/meow/cats) and your stats are never touched.
set -euo pipefail

REPO="${MEOW_REPO:-https://github.com/KyblikPlnejCeleru/meow}"
BRANCH="${MEOW_BRANCH:-main}"
PREFIX="${PREFIX:-$HOME/.local}"
BIN_DIR="${BIN_DIR:-$PREFIX/bin}"
if [ "$PREFIX" = "$HOME/.local" ]; then
    DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/meow"
else
    DATA_DIR="$PREFIX/share/meow"
fi
SHARE_DIR="${DATA_DIR%/meow}"

green=$'\033[38;2;158;206;106m'; blue=$'\033[38;2;122;162;247m'; reset=$'\033[0m'
[ -t 1 ] || { green=""; blue=""; reset=""; }
say()  { printf '%s%s%s\n' "$green" "$*" "$reset"; }
note() { printf '%s%s%s\n' "$blue" "$*" "$reset"; }

# 1) source: local clone or download from GitHub
src="${BASH_SOURCE[0]:-}"
if [ -n "$src" ] && [ -f "$(dirname "$src")/meow" ] && [ -d "$(dirname "$src")/cats" ]; then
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

# 2) clean up the old v1 layout (sounds lived directly in the data dir)
for f in meow.wav meow-high.wav meow-low.wav meow-kitten.wav; do rm -f "$DATA_DIR/$f"; done

# 3) install
manifest="$DATA_DIR/MANIFEST"
mkdir -p "$BIN_DIR" "$DATA_DIR/cats" "$DATA_DIR/sounds"
: > "$manifest.tmp"
put() {   # put MODE SRC DEST
    mkdir -p "$(dirname "$3")"
    install -m "$1" "$2" "$3"
    echo "$3" >> "$manifest.tmp"
}
put 755 "$SRC/meow" "$BIN_DIR/meow"
for f in "$SRC"/cats/*.txt;   do put 644 "$f" "$DATA_DIR/cats/${f##*/}"; done
for f in "$SRC"/sounds/*.wav; do put 644 "$f" "$DATA_DIR/sounds/${f##*/}"; done
[ -f "$SRC/CREDITS.md" ] && put 644 "$SRC/CREDITS.md" "$DATA_DIR/CREDITS.txt"
if [ -d "$SRC/completions" ]; then
    put 644 "$SRC/completions/meow.bash" "$SHARE_DIR/bash-completion/completions/meow"
    put 644 "$SRC/completions/_meow"     "$SHARE_DIR/zsh/site-functions/_meow"
    put 644 "$SRC/completions/meow.fish" "$SHARE_DIR/fish/vendor_completions.d/meow.fish"
fi
[ -f "$SRC/man/meow.1" ] && put 644 "$SRC/man/meow.1" "$SHARE_DIR/man/man1/meow.1"
mv "$manifest.tmp" "$manifest"

say "Installed meow $("$BIN_DIR/meow" --version | cut -d' ' -f2) into:"
printf '  %s\n' "$BIN_DIR/meow" "$DATA_DIR"

# 4) PATH hint
case ":$PATH:" in
    *":$BIN_DIR:"*) ;;
    *)
        note ""
        note "Note: $BIN_DIR is not in your PATH. Add it with:"
        note "  bash/zsh:  echo 'export PATH=\"$BIN_DIR:\$PATH\"' >> ~/.bashrc"
        note "  fish:      fish_add_path $BIN_DIR"
        ;;
esac

say ""
say "Done! Try:  meow      (more: meow --help)"
