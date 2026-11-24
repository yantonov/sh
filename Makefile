.PHONY: help common linux mac check

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  common - link common dot files into \$$HOME"
	@echo "  linux  - link linux dot files into \$$HOME"
	@echo "  mac    - link mac dot files into \$$HOME"
	@echo "  check  - placeholder, always passes"

common:
	cd common/dotfiles && dot link

linux:
	cd linux/dotfiles && dot link

mac:
	cd mac/dotfiles && dot link

check:
	@echo "ALL CHECKS PASSED"
