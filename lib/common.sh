#!/usr/bin/env bash
# Shared helpers. Source this file; do not run it directly.
# Compatible with the bash 3.2 that ships with macOS.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN="${DRY_RUN:-0}"
ASSUME_YES="${ASSUME_YES:-0}"
BREW_BIN="/opt/homebrew/bin/brew"

log() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mWARN:\033[0m %s\n' "$*" >&2; }

# Run a command, or only print it when DRY_RUN=1.
run() {
  if [[ "$DRY_RUN" == 1 ]]; then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

confirm() {
  [[ "$ASSUME_YES" == 1 || "$DRY_RUN" == 1 ]] && return 0
  local reply
  read -r -p "$1 [y/N] " reply
  [[ "$reply" =~ ^[Yy]$ ]]
}

require_macos() {
  if [[ "$(uname -s)" != "Darwin" ]]; then
    warn "These scripts only support macOS."
    exit 1
  fi
}

# Put Homebrew on PATH for this process if it is installed.
load_brew() {
  if ! command -v brew >/dev/null 2>&1 && [[ -x "$BREW_BIN" ]]; then
    eval "$("$BREW_BIN" shellenv)"
  fi
}

# Append a marked block to a file unless the marker is already present.
append_block_once() {
  local file="$1" marker="$2" content="$3"
  if [[ -f "$file" ]] && grep -qF "$marker" "$file"; then
    return 0
  fi
  if [[ "$DRY_RUN" == 1 ]]; then
    echo "[dry-run] append '$marker' block to $file"
  else
    printf '\n%s\n%s\n' "$marker" "$content" >>"$file"
  fi
}
