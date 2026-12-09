#!/usr/bin/env bash
# Usage: ./setup.sh [--dry-run] [-y] [step ...]
# Steps (default: all, in this order): mac brew shell dotfiles lang ssh
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

steps=()
for arg in "$@"; do
  case "$arg" in
    --dry-run) export DRY_RUN=1 ;;
    -y | --yes) export ASSUME_YES=1 ;;
    -h | --help)
      sed -n '2,3p' "$0"
      exit 0
      ;;
    mac | brew | shell | dotfiles | lang | ssh) steps+=("$arg") ;;
    *)
      echo "Unknown argument: $arg" >&2
      exit 1
      ;;
  esac
done

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Only macOS is supported."
  exit 1
fi

if [[ ${#steps[@]} -eq 0 ]]; then
  steps=(mac brew shell dotfiles lang ssh)
fi

script_for() {
  case "$1" in
    mac) echo lib/mac_setup.sh ;;
    brew) echo lib/brew_setup.sh ;;
    shell) echo lib/shell_setup.sh ;;
    dotfiles) echo lib/dotfile_setup.sh ;;
    lang) echo lib/lang_setup.sh ;;
    ssh) echo lib/ssh_setup.sh ;;
  esac
}

for step in "${steps[@]}"; do
  echo "=== $step ==="
  bash "$(script_for "$step")"
done

echo "Done. Open a new terminal. Then, in tmux, press prefix + I to install plugins."
