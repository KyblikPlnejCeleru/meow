# Changelog

## 2.0.0

### New
- The cat says your text in a speech bubble: `meow "hi"` or `command | meow`.
- `--after CMD`: run a command, then a happy or grumpy cat tells you the result and the time.
- 20 new cats (32 in total), with rarity (common, rare, legendary) and shiny cats.
- Seasonal cats on special days. Sleepy cats at night. Caturday.
- Phrases per cat, and meows in 20+ languages.
- Cat collection and statistics: `--collection`, `--stats`.
- `--cat NAME`, `--daily`, `--rainbow`, `--theme` (7 themes), `--names`, `--help`, `--version`.
- Config file `~/.config/meow/config` and own cats in `~/.config/meow/cats/`.
- Shell completions for bash, zsh and fish. Man page. Makefile.
- Tests and CI on Linux and macOS. ShellCheck clean.

### Better
- Works on macOS (bash 3.2, `afplay`) and WSL. More sound players: `aplay`, `play`, `ffplay`.
- Runs straight from a git clone and through symlinks.
- 256-color fallback for terminals without 24-bit color. Respects `NO_COLOR`. No escape codes in pipes.
- Installer: `PREFIX` for system-wide installs, a manifest, and an upgrade path from 1.x.
- Uninstaller removes only installed files and keeps your own cats.

### Fixed
- The second meow used `paplay` even on systems with only `pw-play`.
- Errors when no cats or sounds were found.
- Unknown options were silently ignored.

## 1.0.0
- First version: 12 cats, 6 colors, 12 phrases, 4 meow sounds.
