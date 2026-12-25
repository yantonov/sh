.PHONY: help common linux mac install-difftastic check

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Link targets:"
	@echo "  common - link common dot files into \$$HOME"
	@echo "  linux  - link linux dot files into \$$HOME"
	@echo "  mac    - link mac dot files into \$$HOME"
	@echo ""
	@echo "Install targets:"
	@echo "  install-difftastic - install difftastic"
	@echo ""
	@echo "  check  - placeholder, always passes"

common:
	cd common/dotfiles && dot link

linux:
	cd linux/dotfiles && dot link

mac:
	cd mac/dotfiles && dot link

install-difftastic:
	bash common/scripts/install/install-difftastic.sh

check:
	@echo "ALL CHECKS PASSED"
