#!/usr/bin/env bash
# Language toolchains: Node (fnm + corepack), Python (uv), Rust (rustup).
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_macos
load_brew
# rustup is keg-only in Homebrew
export PATH="/opt/homebrew/opt/rustup/bin:$HOME/.cargo/bin:$PATH"

log "Node"
if command -v fnm >/dev/null 2>&1; then
  run fnm install 24
  run fnm default 24
  if [[ "$DRY_RUN" != 1 ]]; then
    eval "$(fnm env --shell bash)"
    fnm use 24 >/dev/null
  fi
  run corepack enable
fi

log "Python"
if command -v uv >/dev/null 2>&1; then
  run uv python install 3.13
  for tool in ruff pyright pre-commit; do
    run uv tool install "$tool"
  done
fi

log "Rust"
if command -v rustup >/dev/null 2>&1; then
  run rustup default stable
  run rustup component add clippy rustfmt rust-analyzer
fi
if command -v cargo-binstall >/dev/null 2>&1; then
  run cargo binstall --no-confirm cargo-machete
fi
