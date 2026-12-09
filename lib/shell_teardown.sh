#!/usr/bin/env bash
# Remove Oh My Zsh and tpm.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

ZSH="${ZSH:-$HOME/.oh-my-zsh}"

confirm "Remove $ZSH and ~/.tmux/plugins?" || exit 0
run rm -rf "$ZSH" "$HOME/.tmux/plugins"
