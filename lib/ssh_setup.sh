#!/usr/bin/env bash
# SSH key + config (idempotent) and permissions for ~/.ssh and ~/.certs.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos

SSH_DIR="$HOME/.ssh"
LABEL="$(whoami)-$(date +%Y-%m-%d)"
KEY="$SSH_DIR/$LABEL"
MARKER="# --- managed by dot ---"

run mkdir -p "$SSH_DIR"
run chmod 700 "$SSH_DIR"

# Only create a key (and the Host * defaults that point at it) on a machine without an ed25519 key.
if compgen -G "$SSH_DIR/*.pub" >/dev/null && grep -qlE '^ssh-ed25519 ' "$SSH_DIR"/*.pub; then
  log "An ed25519 key already exists in $SSH_DIR; not generating another"
else
  log "Generating ed25519 key $KEY"
  run ssh-keygen -t ed25519 -a 100 -C "$LABEL" -f "$KEY"
  run ssh-add --apple-use-keychain "$KEY"
  log "Adding Host * defaults to $SSH_DIR/config"
  append_block_once "$SSH_DIR/config" "$MARKER" "Host *
  UseKeychain yes
  AddKeysToAgent yes
  IdentitiesOnly yes
  IdentityFile $KEY"
  run chmod 600 "$SSH_DIR/config"
fi

if [[ -d "$HOME/.certs" ]]; then
  log "Tightening permissions in ~/.certs"
  run chmod 700 "$HOME/.certs"
  run find "$HOME/.certs" -type f \( -name '*.key' -o -name '*.p12' -o -name 'private*' \) -exec chmod 600 {} +
fi
