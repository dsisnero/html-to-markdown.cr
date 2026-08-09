#!/usr/bin/env bash
# Fetch the prebuilt html-to-markdown-ffi shared library from the upstream
# GitHub release and stage it into .lib/ for crystal linking.
set -euo pipefail

VERSION="${HTML_TO_MARKDOWN_FFI_VERSION:-3.10.6}"
REPO="${HTML_TO_MARKDOWN_FFI_REPO:-xberg-io/html-to-markdown}"
LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.lib"
mkdir -p "$LIB_DIR"

detect_target() {
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64)  echo "x86_64-unknown-linux-gnu" ;;
    Linux-aarch64) echo "aarch64-unknown-linux-gnu" ;;
    Darwin-arm64)  echo "aarch64-apple-darwin" ;;
    Darwin-x86_64) echo "x86_64-apple-darwin" ;;
    MINGW*|MSYS*|CYGWIN*) echo "x86_64-pc-windows-msvc" ;;
    *) echo "unsupported platform: $(uname -s)-$(uname -m)" >&2; exit 1 ;;
  esac
}

TARGET="$(detect_target)"
ASSET="html-to-markdown-rs-ffi-v${VERSION}-${TARGET}.tar.gz"
URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ASSET}"
echo "Downloading ${ASSET} from ${REPO}..."
curl -fL --retry 3 -o "${LIB_DIR}/${ASSET}" "$URL"
tar -xzf "${LIB_DIR}/${ASSET}" -C "${LIB_DIR}"
rm -f "${LIB_DIR}/${ASSET}"
find "${LIB_DIR}" -type f \( -name "libhtml_to_markdown_ffi.so" -o -name "libhtml_to_markdown_ffi.dylib" -o -name "html_to_markdown_ffi.dll" \) -exec cp {} "${LIB_DIR}/" \;
echo "html-to-markdown-ffi staged at ${LIB_DIR}"
