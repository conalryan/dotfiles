#!/usr/bin/env bash
# Remove the symlinks created by dotfile_setup.sh. Backups and ~/.secrets.zsh are kept.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
load_brew

TARGET="${TARGET:-$HOME}"

confirm "Unlink dotfiles from $TARGET?" || exit 0
run stow --no-folding --delete --dir="$REPO_ROOT" --target="$TARGET" dotfiles
log "Restore previous files from $TARGET/.dotfiles_backup if needed."
