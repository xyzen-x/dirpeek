#!/usr/bin/env sh
# Install dirpeek to ~/.local/bin (override with PREFIX_BIN=/some/dir).
set -eu
BIN="${PREFIX_BIN:-$HOME/.local/bin}"
URL="https://raw.githubusercontent.com/xyzen-x/dirpeek/main/dirpeek"

command -v python3 >/dev/null 2>&1 || { echo "dirpeek needs python3" >&2; exit 1; }
mkdir -p "$BIN"

SRC="$(dirname "$0")/dirpeek"
if [ -f "$SRC" ]; then
  cp "$SRC" "$BIN/dirpeek"
elif command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$BIN/dirpeek"
else
  wget -qO "$BIN/dirpeek" "$URL"
fi
chmod +x "$BIN/dirpeek"
echo "Installed $BIN/dirpeek"
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Note: $BIN is not on your PATH." ;; esac
