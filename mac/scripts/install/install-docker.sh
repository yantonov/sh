#!/bin/sh

DOCKER_BIN="${HOME}/.docker/bin"
LOCAL_BIN="${LOCAL_BIN:-${HOME}/.local/bin}"
LINK_PATH="${LOCAL_BIN}/docker_distr"

mkdir -p "${LOCAL_BIN}"

if [ -L "${LINK_PATH}" ]; then
    if [ "$(readlink "${LINK_PATH}")" != "${DOCKER_BIN}" ]; then
        rm "${LINK_PATH}"
        ln -s "${DOCKER_BIN}" "${LINK_PATH}"
    fi
elif [ ! -e "${LINK_PATH}" ]; then
    ln -s "${DOCKER_BIN}" "${LINK_PATH}"
else
    echo "${LINK_PATH} exists and is not a symlink" >&2
    exit 1
fi
