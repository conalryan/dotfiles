#!/usr/bin/env bash
# Usage: ./teardown.sh [--dry-run] [-y] [step ...]
# Steps (default: all): ssh dotfiles shell brew
# Never deletes SSH keys, ~/.secrets.zsh, or ~/.dotfiles_backup.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

steps=()
for arg in "$@"; do
  case "$arg" in
    --dry-run) export DRY_RUN=1 ;;
    -y | --yes) export ASSUME_YES=1 ;;
    -h | --help)
      sed -n '2,4p' "$0"
      exit 0
      ;;
    ssh | dotfiles | shell | brew) steps+=("$arg") ;;
    *)
      echo "Unknown argument: $arg" >&2
      exit 1
      ;;
  esac
done

if [[ ${#steps[@]} -eq 0 ]]; then
  steps=(ssh dotfiles shell brew)
fi

script_for() {
  case "$1" in
    ssh) echo lib/ssh_teardown.sh ;;
    dotfiles) echo lib/dotfile_teardown.sh ;;
    shell) echo lib/shell_teardown.sh ;;
    brew) echo lib/brew_teardown.sh ;;
  esac
}

for step in "${steps[@]}"; do
  echo "=== $step ==="
  bash "$(script_for "$step")"
done
