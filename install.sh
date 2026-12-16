#!/usr/bin/env bash
# Install dirpeek (a single Python 3 script) to $PREFIX/bin (default ~/.local).
# Usage: install.sh [--uninstall]
set -euo pipefail

REPO="xyzen-x/dirpeek"
URL="https://github.com/$REPO/releases/latest/download/dirpeek"
BIN="${PREFIX:-$HOME/.local}/bin"

if [ "${1:-}" = "--uninstall" ]; then
  rm -f "$BIN/dirpeek"
  echo "Removed $BIN/dirpeek"
  exit 0
fi

command -v python3 >/dev/null 2>&1 || { echo "dirpeek needs python3" >&2; exit 1; }
mkdir -p "$BIN"

HERE="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
if [ -n "$HERE" ] && [ -f "$HERE/dirpeek" ]; then
  cp "$HERE/dirpeek" "$BIN/dirpeek"
elif command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$BIN/dirpeek"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$BIN/dirpeek" "$URL"
else
  echo "Need curl or wget to download dirpeek" >&2; exit 1
fi
chmod +x "$BIN/dirpeek"

echo "Installed $BIN/dirpeek"
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Note: $BIN is not on your PATH." ;; esac
