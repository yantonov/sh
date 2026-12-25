#!/bin/sh

LATEST_VERSION_PAGE="https://github.com/gohugoio/hugo/releases/latest"

LATEST_VERSION=$(
    curl -s -L "${LATEST_VERSION_PAGE}" \
    | grep -E '.*/gohugoio/hugo/releases/tag/v[0-9.]+".*' \
    | sed -E 's/.*\/gohugoio\/hugo\/releases\/tag\/v([0-9.]+)".*/\1/' \
    | head -n 1 \
    || echo ""
)

if [ -z "${LATEST_VERSION}" ]; then
    echo "cannot detect latest version automatically from page ${LATEST_VERSION_PAGE}"
    exit 1
fi

echo "Latest version: ${LATEST_VERSION}"

VERSION="${LATEST_VERSION}"
TARGET_DIR="${HOME}/Development/bin"
HUGO_DIR="hugo-${VERSION}"
LOCAL_BIN_DIR="${LOCAL_BIN:-${HOME}/.local/bin}"

if [ -d "${TARGET_DIR}/${HUGO_DIR}" ]; then
    echo "hugo ${VERSION} already exists"
fi

PLATFORM=$(uname)

case "${PLATFORM}" in
    Linux)
        DIST_URL="https://github.com/gohugoio/hugo/releases/download/v${VERSION}/hugo_extended_${VERSION}_Linux-64bit.tar.gz"
        TARGET_DIST_FILENAME="hugo-${VERSION}.tar.gz"
        EXECUTABLE_NAME="hugo"
        ;;
    Darwin)
        DIST_URL="https://github.com/gohugoio/hugo/releases/download/v${VERSION}/hugo_${VERSION}_darwin-universal.pkg"
        TARGET_DIST_FILENAME="hugo-${VERSION}.pkg"
        EXECUTABLE_NAME="hugo"
        ;;
    MINGW*)
        DIST_URL="https://github.com/gohugoio/hugo/releases/download/v${VERSION}/hugo_extended_${VERSION}_windows-amd64.zip"
        TARGET_DIST_FILENAME="hugo-${VERSION}.zip"
        EXECUTABLE_NAME="hugo.exe"
        ;;
    *)
        echo "unsupported platform: ${PLATFORM}"
        exit 1
        ;;
esac

if [ ! -d "${TARGET_DIR}/${HUGO_DIR}" ]; then
    cd "${HOME}/Downloads" || exit 1

    mkdir -p "${HUGO_DIR}"

    echo "Downloading ${DIST_URL}"

    curl -fL -o "${TARGET_DIST_FILENAME}" "${DIST_URL}" || {
        echo "download failed"
        exit 1
    }

    case "${PLATFORM}" in
        Linux)
            tar xfv "${TARGET_DIST_FILENAME}" --directory "${HUGO_DIR}" || {
                echo "failed to extract archive"
                exit 1
            }
            ;;
        Darwin)
            pkgutil --expand-full "${TARGET_DIST_FILENAME}" "${HUGO_DIR}/expanded" || {
                echo "failed to extract package"
                exit 1
            }
            ;;
        MINGW*)
            unzip -d "${HUGO_DIR}" "${TARGET_DIST_FILENAME}" || {
                echo "failed to extract archive"
                exit 1
            }
            ;;
    esac

    mkdir -p "${TARGET_DIR}"
    mv "${HUGO_DIR}" "${TARGET_DIR}"

    rm -f "${TARGET_DIST_FILENAME}"
fi

cd "${TARGET_DIR}/${HUGO_DIR}" || exit 1

mkdir -p bin

VERSIONED_EXECUTABLE=$(find . -type f -name "${EXECUTABLE_NAME}" | head -n 1)

if [ -z "${VERSIONED_EXECUTABLE}" ]; then
    echo "can't find hugo executable"
    exit 1
fi

ln -sfn "$(pwd)/${VERSIONED_EXECUTABLE#./}" bin/hugo || exit 1
ln -sfn "$(pwd)/bin/hugo" "${TARGET_DIR}/hugo" || exit 1

mkdir -p "${LOCAL_BIN_DIR}" || exit 1
ln -sfn "$(pwd)/bin/hugo" "${LOCAL_BIN_DIR}/hugo" || exit 1
ln -sfn "$(pwd)" "${LOCAL_BIN_DIR}/hugo_distribution" || exit 1

echo "hugo ${VERSION} has successfully installed :-)"
