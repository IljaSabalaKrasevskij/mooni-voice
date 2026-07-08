#!/usr/bin/env bash
# Fetch + verify + extract the STT model(s) that ship bundled inside the app.
#
# Why: Mooni Voice bundles its recommended model into the DMG so end users never
# hit an external download server. The model files are large (~456 MB) and are
# git-ignored, so this script re-materialises them into src-tauri/resources/
# before `tauri build`. Run it once after a fresh clone (or whenever the
# resources/models dir is empty). It is idempotent.
#
# The source URL below is only a BUILD-TIME convenience. Once fetched, the file
# is cached under assets/ so you can rebuild without any network, and users
# depend on nothing.
set -euo pipefail

# --- model definition (must match src-tauri/src/managers/model.rs) ---
MODEL_DIR_NAME="parakeet-tdt-0.6b-v3-int8"
ARCHIVE_URL="https://blob.handy.computer/parakeet-v3-int8.tar.gz"
ARCHIVE_SHA256="43d37191602727524a7d8c6da0eef11c4ba24320f5b4730f1a2497befc2efa77"

# --- paths ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_TAURI_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
DEST_DIR="$SRC_TAURI_DIR/resources/models/$MODEL_DIR_NAME"
CACHE_DIR="$SRC_TAURI_DIR/assets"
ARCHIVE_PATH="$CACHE_DIR/$MODEL_DIR_NAME.tar.gz"

if [ -d "$DEST_DIR" ] && [ -n "$(ls -A "$DEST_DIR" 2>/dev/null)" ]; then
  echo "✓ Bundled model already present at $DEST_DIR — nothing to do."
  exit 0
fi

mkdir -p "$CACHE_DIR"

# 1. Download (cached) ---------------------------------------------------------
if [ ! -f "$ARCHIVE_PATH" ]; then
  echo "↓ Downloading $ARCHIVE_URL ..."
  curl -fL --retry 3 -o "$ARCHIVE_PATH.partial" "$ARCHIVE_URL"
  mv "$ARCHIVE_PATH.partial" "$ARCHIVE_PATH"
fi

# 2. Verify integrity ----------------------------------------------------------
echo "🔒 Verifying SHA256 ..."
ACTUAL="$(shasum -a 256 "$ARCHIVE_PATH" | awk '{print $1}')"
if [ "$ACTUAL" != "$ARCHIVE_SHA256" ]; then
  echo "✗ SHA256 mismatch!"
  echo "  expected: $ARCHIVE_SHA256"
  echo "  actual:   $ACTUAL"
  echo "  Deleting corrupt download. Re-run to retry."
  rm -f "$ARCHIVE_PATH"
  exit 1
fi
echo "✓ Integrity OK."

# 3. Extract, mirroring the app's own logic (strip a single wrapper dir) --------
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
tar -xzf "$ARCHIVE_PATH" -C "$TMP_DIR"

# If the archive contains exactly one top-level directory, its CONTENTS are the
# model (matches ModelManager's extracted_dirs.len()==1 branch). Otherwise the
# extracted files themselves are the model. (Bash 3.2 compatible — no mapfile.)
NUM_ENTRIES="$(ls -A "$TMP_DIR" | wc -l | tr -d ' ')"
FIRST_ENTRY="$(ls -A "$TMP_DIR" | head -1)"
mkdir -p "$(dirname "$DEST_DIR")"
if [ "$NUM_ENTRIES" -eq 1 ] && [ -d "$TMP_DIR/$FIRST_ENTRY" ]; then
  mv "$TMP_DIR/$FIRST_ENTRY" "$DEST_DIR"
else
  mkdir -p "$DEST_DIR"
  mv "$TMP_DIR"/* "$DEST_DIR"/
fi

echo "✓ Bundled model ready at $DEST_DIR"
ls -la "$DEST_DIR"
