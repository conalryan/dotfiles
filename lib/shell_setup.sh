#!/usr/bin/env bash
# Oh My Zsh and its custom plugins (idempotent).
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos

ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"

if [[ ! -d "$ZSH" ]]; then
  log "Installing Oh My Zsh"
  # RUNZSH/CHSH: do not exec zsh or change shell; KEEP_ZSHRC: dotfile_setup links ~/.zshrc later.
  run bash -c 'curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh | RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh'
fi

clone_plugin() {
  local name="$1" url="$2"
  if [[ ! -d "$ZSH_CUSTOM/plugins/$name" ]]; then
    log "Installing plugin $name"
    run git clone --depth=1 "$url" "$ZSH_CUSTOM/plugins/$name"
  fi
}

clone_plugin zsh-autosuggestions https://github.com/zsh-users/zsh-autosuggestions
clone_plugin zsh-history-substring-search https://github.com/zsh-users/zsh-history-substring-search
clone_plugin zsh-syntax-highlighting https://github.com/zsh-users/zsh-syntax-highlighting

# tmux plugin manager (plugins install with: prefix + I)
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  log "Installing tpm"
  run git clone --depth=1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi
