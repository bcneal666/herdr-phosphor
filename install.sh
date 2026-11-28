#!/usr/bin/env bash
# Install the phosphor look into ~/.config/herdr-app (or $HERDR_APP_HOME).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
mkdir -p "$DEST"
if [ -f "$DEST/keys.json" ]; then cp "$DEST/keys.json" "$DEST/keys.json.bak-$(date +%s)"; fi
for d in themes layouts backgrounds icons-green mods; do mkdir -p "$DEST/$d"; cp -r "$HERE/$d/." "$DEST/$d/"; done
cp "$HERE/programs.json" "$HERE/keys.json" "$DEST/"
echo "Installed to $DEST. Select the 'phosphor' layout (ctrl-shift-l) in Herdr."
