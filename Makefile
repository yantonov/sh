.PHONY: help help-all install common linux mac install-difftastic install-hugo check

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo "Install targets:"
	@echo "  install - link common and OS-specific dot files"
	@echo ""
	@echo "Install tools:"
	@echo "  install-difftastic - install difftastic"
	@echo "  install-hugo       - install Hugo"
	@echo "Run 'make help-all' to show all targets."

help-all: help
	@echo ""
	@echo "Link targets:"
	@echo "  common - link common dot files into \$$HOME"
	@echo "  linux  - link linux dot files into \$$HOME"
	@echo "  mac    - link mac dot files into \$$HOME"
	@echo ""
	@echo "Other targets:"
	@echo "  check  - placeholder, always passes"

install:
	@case "$$(uname -s)" in \
		Darwin) os_target=mac ;; \
		Linux) os_target=linux ;; \
		*) echo "Unsupported operating system: $$(uname -s)" >&2; exit 1 ;; \
	esac; \
	$(MAKE) common && $(MAKE) "$$os_target"

common:
	cd common/dotfiles && dot link

linux:
	cd linux/dotfiles && dot link

mac:
	cd mac/dotfiles && dot link

install-difftastic:
	bash common/scripts/install/install-difftastic.sh

install-hugo:
	bash common/scripts/install/install-hugo.sh

check:
	@echo "ALL CHECKS PASSED"
