#!/usr/bin/env bash
# macOS system updates, Xcode CLT and developer-friendly defaults.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos

log "Software updates"
run sudo softwareupdate --install --all

if ! xcode-select -p >/dev/null 2>&1; then
  log "Installing Xcode Command Line Tools"
  run xcode-select --install
fi

# Only needed for x86_64-only tools: INSTALL_ROSETTA=1 ./setup.sh mac
if [[ "${INSTALL_ROSETTA:-0}" == 1 ]] && ! /usr/bin/pgrep -q oahd; then
  log "Installing Rosetta"
  run softwareupdate --install-rosetta --agree-to-license
fi

log "Applying macOS defaults"
# Keyboard: fast key repeat, no press-and-hold accent popup (key repeat in editors)
run defaults write NSGlobalDomain KeyRepeat -int 2
run defaults write NSGlobalDomain InitialKeyRepeat -int 15
run defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Typing: no smart substitutions in code/text fields
run defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
run defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
run defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

# Finder
run defaults write NSGlobalDomain AppleShowAllExtensions -bool true
run defaults write com.apple.finder AppleShowAllFiles -bool true
run defaults write com.apple.finder ShowPathbar -bool true
run defaults write com.apple.finder _FXSortFoldersFirst -bool true
run defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Dock
run defaults write com.apple.dock autohide -bool true
run defaults write com.apple.dock show-recents -bool false

run killall Finder Dock || true
