#!/bin/sh
set -eu

mkdir -p "$HOME/bin"
cd "$HOME/bin"
ln -sfn "$HOME/.cargo/env" cargo_env
