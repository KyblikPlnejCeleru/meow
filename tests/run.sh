#!/usr/bin/env bash
# meow test suite. Plain bash, no dependencies. Run: bash tests/run.sh
# shellcheck disable=SC2015,SC2181,SC2034  # "A && ok || bad" is safe here: ok never fails
cd "$(dirname "$0")/.." || exit 1
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
export MEOW_STATE_DIR="$tmp/state" MEOW_QUIET=1 MEOW_NO_STDIN=1 LANG=C.UTF-8 HOME="$tmp/home"
unset NO_COLOR XDG_CONFIG_HOME XDG_DATA_HOME XDG_STATE_HOME
pass=0 fail=0
ok()  { pass=$((pass + 1)); printf '  ok    %s\n' "$1"; }
bad() { fail=$((fail + 1)); printf '  FAIL  %s\n' "$1"; [ -n "${2:-}" ] && printf '%s\n' "$2" | sed 's/^/        /'; }
check() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else bad "$name"; fi; }
has()   { case "$2" in *"$3"*) ok "$1" ;; *) bad "$1" "$2" ;; esac; }

echo "meow tests"
out=$(./meow --version);                has "version" "$out" "meow 2."
out=$(./meow --help);                   has "help" "$out" "Usage:"
./meow --nope >/dev/null 2>&1;          [ $? -eq 2 ] && ok "unknown option exits 2" || bad "unknown option exits 2"
n=$(./meow --names | wc -l);            [ "$n" -ge 30 ] && ok "at least 30 cats ($n)" || bad "at least 30 cats" "$n"
out=$(./meow --list);                   has "list shows art" "$out" "/\\_/\\"
out=$(./meow -c loaf);                  has "cat by name" "$out" "\`---'"
out=$(./meow -c 1);                     has "cat by number" "$out" "/\\_____/\\"
./meow -c nosuchcat >/dev/null 2>&1;    [ $? -eq 2 ] && ok "unknown cat exits 2" || bad "unknown cat exits 2"
out=$(./meow -c loaf);                  case "$out" in *$'\033'*) bad "no colors in a pipe" ;; *) ok "no colors in a pipe" ;; esac
out=$(./meow -c loaf --color always);   has "--color always" "$out" $'\033['
out=$(./meow --theme nope 2>&1);        has "unknown theme" "$out" "unknown theme"
out=$(./meow -c loaf "hello world");    has "speech bubble" "$out" "│ hello world │"
out=$(LANG=C ./meow -c loaf "hi");      has "ASCII bubble without UTF-8" "$out" "| hi |"
out=$(echo "from a pipe" | MEOW_NO_STDIN="" ./meow -c loaf); has "text from stdin" "$out" "from a pipe"
long=$(printf 'word %.0s' $(seq 1 40))
out=$(LANG=C COLUMNS=40 ./meow -c loaf "$long"); w=$(printf '%s\n' "$out" | awk '{ if (length($0) > m) m = length($0) } END { print m }')
[ "$w" -le 40 ] && ok "bubble fits terminal width ($w)" || bad "bubble fits terminal width" "$w"
a=$(./meow --daily); b=$(./meow --daily); [ "$a" = "$b" ] && ok "daily cat is stable" || bad "daily cat is stable"
a=$(MEOW_NO_STATS=1 MEOW_SEED=7 ./meow); b=$(MEOW_NO_STATS=1 MEOW_SEED=7 ./meow); [ "$a" = "$b" ] && ok "MEOW_SEED is stable" || bad "MEOW_SEED is stable"
./meow --after true >/dev/null;         [ $? -eq 0 ] && ok "--after passes exit 0" || bad "--after passes exit 0"
out=$(./meow --after sh -c 'exit 7');   [ $? -eq 7 ] && ok "--after passes exit 7" || bad "--after passes exit 7"
has "--after grumpy message" "$out" "failed (exit 7)"
rm -rf "$MEOW_STATE_DIR"
for i in 1 2 3; do ./meow >/dev/null; done
out=$(./meow --stats);                  has "stats count" "$out" "cats met:        3"
out=$(./meow --collection);             has "collection" "$out" "cats found"
MEOW_NO_STATS=1 ./meow >/dev/null; out=$(./meow --stats); has "MEOW_NO_STATS" "$out" "cats met:        3"
seasonal=0
for i in $(seq 1 30); do
    out=$(MEOW_NOW="2026-10-31 12" MEOW_NO_STATS=1 ./meow); case "$out" in *"(o o)"*) seasonal=1; break ;; esac
done
[ $seasonal -eq 1 ] && ok "halloween cat on 31 October" || bad "halloween cat on 31 October"
seasonal=0
for i in $(seq 1 60); do
    out=$(MEOW_NOW="2026-06-01 12" MEOW_NO_STATS=1 ./meow); case "$out" in *"(o o)"*) seasonal=1; break ;; esac
done
[ $seasonal -eq 0 ] && ok "no halloween cat in June" || bad "no halloween cat in June"
mkdir -p "$HOME/.config/meow/cats"; printf ' my own cat =^.^=\n' > "$HOME/.config/meow/cats/mine.txt"
out=$(./meow -c mine);                  has "own cats from ~/.config" "$out" "my own cat"
printf 'theme = nope\n' > "$HOME/.config/meow/config"
out=$(./meow 2>&1);                     has "config file is read" "$out" "unknown theme"
rm -rf "$HOME/.config"

# install / uninstall
PREFIX="$tmp/prefix" ./install.sh >/dev/null 2>&1 && ok "install into PREFIX" || bad "install into PREFIX"
out=$("$tmp/prefix/bin/meow" -c loaf);  has "installed meow runs" "$out" "\`---'"
check "man page installed" test -f "$tmp/prefix/share/man/man1/meow.1"
check "bash completion installed" test -f "$tmp/prefix/share/bash-completion/completions/meow"
mkdir -p "$tmp/prefix/share/meow/cats"; echo x > "$tmp/prefix/share/meow/cats/user.txt"
PREFIX="$tmp/prefix" ./uninstall.sh >/dev/null 2>&1 && ok "uninstall" || bad "uninstall"
check "uninstall removes meow" test ! -e "$tmp/prefix/bin/meow"
check "uninstall keeps user cats" test -f "$tmp/prefix/share/meow/cats/user.txt"

# macOS ships bash 3.2: refuse bash 4+ features
if grep -nE 'declare -A|mapfile|readarray|\$\{[a-z_]+(,,|\^\^)|;;&|local -n|declare -n|\[\[ -v|coproc|EPOCH|BASHPID|wait -n|\|&|&>>' meow install.sh uninstall.sh; then
    bad "no bash 4+ features"
else
    ok "no bash 4+ features"
fi
if command -v shellcheck >/dev/null; then
    check "shellcheck" shellcheck -s bash meow install.sh uninstall.sh
fi

echo
echo "$pass passed, $fail failed"
[ $fail -eq 0 ]
