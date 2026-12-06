PREFIX ?= $(HOME)/.local

.PHONY: install uninstall test lint

install:
	PREFIX="$(PREFIX)" ./install.sh

uninstall:
	PREFIX="$(PREFIX)" ./uninstall.sh

test:
	bash tests/run.sh

lint:
	shellcheck -s bash meow install.sh uninstall.sh tests/run.sh
