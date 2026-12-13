#!/bin/sh
set -eu

DEST="/usr/share/hope-ui"
SRC="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

if [ ! -s "$SRC/index.html" ] || [ ! -s "$SRC/app.js" ]; then
  echo "Hope UI files not found beside install.sh" >&2
  exit 1
fi

mkdir -p "$DEST"
cp "$SRC/index.html" "$DEST/index.html"
cp "$SRC/app.js" "$DEST/app.js"
chmod 0644 "$DEST/index.html" "$DEST/app.js"

echo "Hope UI installed to $DEST"
echo "Next: enable Honk Native API and set native_api.ui to '$DEST'."
echo "Restart Honk, then open its /ui/ page from a trusted LAN device."
