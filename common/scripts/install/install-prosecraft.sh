#!/bin/sh

set -eu

REPO_URL="git@github.com:yantonov/prosecraft.git"
INSTALL_DIR="$HOME/Development/git/cli/prosecraft"

mkdir -p "$(dirname "$INSTALL_DIR")"

if [ ! -d "$INSTALL_DIR/.git" ]; then
    if [ -e "$INSTALL_DIR" ]; then
        printf 'Install path exists and is not a git repository: %s\n' "$INSTALL_DIR" >&2
        exit 1
    fi
    git clone "$REPO_URL" "$INSTALL_DIR"
fi

make -C "$INSTALL_DIR" install
