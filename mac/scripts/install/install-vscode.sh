#!/usr/bin/env bash
set -euo pipefail

VSCODE_BIN="${VSCODE_BIN:-/Applications/Visual Studio Code.app/Contents/Resources/app/bin}"
LOCAL_BIN="${LOCAL_BIN:-${HOME}/.local/bin}"
LINK_PATH="${LOCAL_BIN}/vscode-distr"

if [ ! -x "${VSCODE_BIN}/code" ]; then
    echo "VS Code command not found at ${VSCODE_BIN}/code" >&2
    exit 1
fi

mkdir -p "${LOCAL_BIN}"

if [ -L "${LINK_PATH}" ]; then
    if [ "$(readlink "${LINK_PATH}")" != "${VSCODE_BIN}" ]; then
        rm "${LINK_PATH}"
        ln -s "${VSCODE_BIN}" "${LINK_PATH}"
    fi
elif [ ! -e "${LINK_PATH}" ]; then
    ln -s "${VSCODE_BIN}" "${LINK_PATH}"
else
    echo "${LINK_PATH} exists and is not a symlink" >&2
    exit 1
fi

extensions=(
    mogelbrod.quickopener
    hideoo.create
)

for extension in "${extensions[@]}"; do
    "${LINK_PATH}/code" --install-extension "${extension}"
done
