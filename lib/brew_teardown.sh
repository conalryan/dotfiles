#!/usr/bin/env bash
# Remove everything listed in the Brewfile. Casks and formulae only; config is untouched.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos
load_brew

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew already removed"
  exit 0
fi

confirm "Uninstall every formula and cask in the Brewfile?" || exit 0

log "Uninstalling casks"
brew bundle list --file="$REPO_ROOT/Brewfile" --cask | while read -r name; do
  run brew uninstall --cask "$name" || true
done

log "Uninstalling formulae"
brew bundle list --file="$REPO_ROOT/Brewfile" --formula | while read -r name; do
  run brew uninstall "$name" || true
done

run brew autoremove
run brew cleanup
