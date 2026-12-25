#!/usr/bin/env bash
set -eu

log() {
    printf '[cargo-llvm-cov] %s\n' "$*"
}

die() {
    printf '[error] %s\n' "$*" >&2
    exit 1
}

command -v cargo >/dev/null 2>&1 || die "Required command not found: cargo"
command -v rustup >/dev/null 2>&1 || die "Required command not found: rustup"
cargo +stable --version >/dev/null 2>&1 || die "rustup toolchain stable is not installed"

# https://github.com/taiki-e/cargo-llvm-cov#installation
cargo +stable install cargo-llvm-cov --locked

log "Installed: $(cargo +stable llvm-cov --version)"
