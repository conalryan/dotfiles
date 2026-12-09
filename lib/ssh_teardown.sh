#!/usr/bin/env bash
# Remove only the config block this repo added. Keys are never deleted.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

CONFIG="$HOME/.ssh/config"
MARKER="# --- managed by dot ---"

if [[ -f "$CONFIG" ]] && grep -qF "$MARKER" "$CONFIG"; then
  confirm "Remove the managed block from $CONFIG?" || exit 0
  if [[ "$DRY_RUN" == 1 ]]; then
    echo "[dry-run] strip managed block from $CONFIG"
  else
    # The block is appended last: drop everything from the marker to EOF.
    sed -i '' "/^$MARKER\$/,\$d" "$CONFIG"
  fi
fi
log "SSH keys in ~/.ssh were left in place. Delete them manually if you really want to."
