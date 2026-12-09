#!/usr/bin/env bash
# Install Homebrew and everything in the Brewfile.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos

if ! command -v brew >/dev/null 2>&1 && [[ ! -x "$BREW_BIN" ]]; then
  log "Installing Homebrew"
  run /bin/bash -c 'script="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" && /bin/bash -c "$script"'
fi
load_brew

if [[ "$DRY_RUN" != 1 ]] && ! command -v brew >/dev/null 2>&1; then
  warn "brew is not available"
  exit 1
fi

log "Updating Homebrew"
run brew update
run brew upgrade

log "Installing Brewfile"
run brew bundle --file="$REPO_ROOT/Brewfile"

log "Cleaning up"
run brew autoremove
run brew cleanup
