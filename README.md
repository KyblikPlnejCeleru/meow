# meow 🐱

A tiny terminal cat that meows. Twelve ASCII cats, random colors, phrases and meow sounds — press enter, get a cat.

```
    /\___/\
   (  o o  )
   (  =^=  )
    (_____)
          mew mew
```

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/KyblikPlnejCeleru/meow/main/install.sh | bash
```

or clone and run the installer:

```sh
git clone https://github.com/KyblikPlnejCeleru/meow.git
cd meow
./install.sh
```

The installer puts the script in `~/.local/bin/meow` and data in `~/.local/share/meow/`.
It tells you if `~/.local/bin` is missing from your `PATH`.

Requirements: `bash`, `curl` (only for the one-liner) and a sound player (`paplay` from
PulseAudio/PipeWire or `pw-play`). No sound player? It still draws the cat.

## Usage

```sh
meow           # random cat + meow
meow --quiet   # cat only, no sound
meow --list    # print every cat
```

## What's random

- 12 different cats (`cats/*.txt`)
- one of 6 colors (Tokyo Night palette)
- one of 12 phrases (`meow~`, `mňau!`, `mrrp?`, `nya~`, …)
- one of 4 meow sounds (normal, high, low, kitten)
- every 5th run meows twice

That's ~3,500 combinations, so you rarely get the same cat twice.

## Add your own cat

Drop a `.txt` file with ASCII art into `~/.local/share/meow/cats/` — it is picked up automatically.

## Uninstall

```sh
rm ~/.local/bin/meow && rm -rf ~/.local/share/meow
```

or run `./uninstall.sh` from the repo.

## License

Code: MIT (see `LICENSE`).
Sound: GFDL, see `CREDITS.md` and `LICENSE-GFDL.txt`.
