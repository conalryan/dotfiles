#!/usr/bin/env bash
# Symlink ./dotfiles into $HOME with GNU Stow. Existing files are backed up first.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos
load_brew

if ! command -v stow >/dev/null 2>&1; then
  warn "stow is missing (brew install stow); run the brew step first"
  [[ "$DRY_RUN" == 1 ]] || exit 1
fi

TARGET="${TARGET:-$HOME}"
BACKUP_DIR="$TARGET/.dotfiles_backup/$(date +%Y%m%d-%H%M%S)"
SRC="$REPO_ROOT/dotfiles"

log "Backing up conflicting files to $BACKUP_DIR"
while IFS= read -r file; do
  rel="${file#"$SRC"/}"
  dest="$TARGET/$rel"
  if [[ -e "$dest" || -L "$dest" ]]; then
    # Already a link into this repo: nothing to do
    if [[ -L "$dest" ]] && [[ "$(readlink "$dest")" == *"dotfiles/$rel" ]]; then
      continue
    fi
    run mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    run mv "$dest" "$BACKUP_DIR/$rel"
  fi
done < <(find "$SRC" -type f)

log "Linking dotfiles"
# --no-folding links files, never whole directories like ~/.config
run stow --no-folding --restow --dir="$REPO_ROOT" --target="$TARGET" dotfiles

# Machine-local, never committed. ~/.zshrc sources it.
SECRETS="$TARGET/.secrets.zsh"
if [[ ! -f "$SECRETS" ]]; then
  log "Creating $SECRETS (chmod 600)"
  if [[ "$DRY_RUN" != 1 ]]; then
    cat >"$SECRETS" <<'EOF'
# Machine-local secrets and work-specific env. Never commit this file.
# Prefer the macOS Keychain over literal values:
#   security add-generic-password -a "$USER" -s artifactory -w
#   export ARTIFACTORY_PASSWORD="$(security find-generic-password -s artifactory -w)"
EOF
    chmod 600 "$SECRETS"
  fi
fi
