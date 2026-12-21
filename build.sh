#!/usr/bin/env bash
set -e

PLUGIN_DIR="$(cd "$(dirname "$0")" && pwd)"
DIST_DIR="$PLUGIN_DIR/dist"
OUTPUT="$DIST_DIR/gaf.plugin"

mkdir -p "$DIST_DIR"

cd "$PLUGIN_DIR"
rm -f /tmp/gaf.plugin
zip -r /tmp/gaf.plugin . \
  --exclude "*.DS_Store" \
  --exclude ".git/*" \
  --exclude ".gitignore" \
  --exclude "dist/*" \
  --exclude "build.sh"

cp /tmp/gaf.plugin "$OUTPUT"
rm /tmp/gaf.plugin

echo "Built: $OUTPUT"
