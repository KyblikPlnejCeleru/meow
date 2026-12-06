# meow 🐱

A terminal cat that meows. 32 ASCII cats, color themes, phrases in 20+ languages,
real meow sounds, a cat collection to complete — and a cat that tells you when your build is done.

```
╭─────────────────────────────────────╮
│ done! make finished in 2m 13s       │
╰─────────────────────────────────────╯
     ╲
     /\_/\
    ( ^o^ )
    / > < \
   (__|_|__)~
```

Works on Linux, macOS (bash 3.2 and newer) and WSL. Only needs `bash`.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/KyblikPlnejCeleru/meow/main/install.sh | bash
```

or clone and run the installer:

```sh
git clone https://github.com/KyblikPlnejCeleru/meow.git
cd meow
./install.sh            # or: make install
```

The installer puts `meow` in `~/.local/bin`, the cats and sounds in `~/.local/share/meow/`,
plus shell completions (bash, zsh, fish) and a man page. It tells you if `~/.local/bin` is
missing from your `PATH`. For all users: `sudo PREFIX=/usr/local ./install.sh`.

To update, run the installer again. You can also run `./meow` directly from the clone.

## Usage

```sh
meow                       # random cat + meow
meow "lunch time!"         # the cat says your text
fortune | meow             # ... or what a command prints
meow --after make -j8      # run a command, then a happy or grumpy cat tells you the result
meow -c loaf               # a specific cat (see meow --list)
meow --rainbow             # rainbow colors
meow -t dracula            # color theme
meow --daily               # the cat of the day (good for ~/.bashrc)
meow --collection          # the cats that you found
meow --stats               # your statistics
meow --quiet               # no sound
meow --help                # all options
```

`meow --after` keeps the exit status of the command, so `meow --after make && make install` works.

## What's random

- **32 cats** with a rarity: common, rare and **legendary** (the king, the astronaut, the ninja…)
- **Shiny cats**: one cat in 64 is golden ✦
- **Phrases**: general ones, cat-specific ones (the loaf says *i am bread*), and meows in 20+
  languages (`mňau`, `miaou`, `мяу`, `にゃー`, `야옹`, `喵`, …)
- **Moods**: sleepy cats at night, *breakfast?* in the morning, and *it's caturday!* on Saturdays
- **Seasonal cats** that come only on special days: New Year, cat days (17 Feb, 22 Feb, 8 Aug),
  Halloween and Christmas
- **4 voices**: normal, high, low and kitten. Some cats have their own voice.
- Sometimes the cat meows twice

## Collection

Each new cat that you meet is added to your collection. See it with `meow --collection`.
Cats that you choose with `--cat` do not count. The data is in `~/.local/state/meow/stats`.
To switch it off, set `stats = off` in the config file.

## Config

Optional file `~/.config/meow/config`:

```ini
sound   = on          # on | off
theme   = catppuccin  # tokyonight catppuccin dracula gruvbox nord pastel mono
color   = auto        # auto | always | never
animate = on          # small typing effect in a terminal
rainbow = off
stats   = on
player  = mpv --really-quiet   # your own sound command (optional)
```

meow respects [`NO_COLOR`](https://no-color.org). It uses 24-bit color when the terminal
supports it, and 256 colors when it does not.

Sound players, in this order: `afplay` (macOS), `pw-play`, `paplay`, `aplay`, `play`, `ffplay`,
and PowerShell on WSL. No sound player? meow still draws the cat.

## Add your own cat

Put a `.txt` file with ASCII art into `~/.config/meow/cats/`. meow finds it automatically.
Optional front matter at the top of the file gives it more character:

```
---
rarity: rare                 # common | rare | legendary
tags: sleepy                 # sleepy cats show up more at night
voice: kitten                # meow | high | low | kitten
phrases: hi!|*purrs*|mrrp?   # separate phrases with |
season: halloween            # only on that day (newyear catday nyanday halloween christmas)
---
    /\_/\
   ( o.o )
    > ^ <
```

Then: `meow -c yourfilename`.

## Uninstall

```sh
./uninstall.sh              # or: make uninstall
./uninstall.sh --purge      # also remove your config and stats
```

The uninstaller removes only the files that the installer added. It keeps your own cats.

## Development

```sh
make test     # tests (plain bash, no dependencies)
make lint     # ShellCheck
```

CI runs the tests on Linux and on macOS (bash 3.2).

## License

Code: MIT (see `LICENSE`).
Sound: GFDL, see `CREDITS.md` and `LICENSE-GFDL.txt`.
