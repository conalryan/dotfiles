# dotfiles

macOS (Apple Silicon) developer setup for TypeScript, Python and Rust: Homebrew, zsh, Ghostty, tmux, Neovim and git, all symlinked from this repo.

> Use at your own risk. Run `./setup.sh --dry-run` first. Existing files are moved to `~/.dotfiles_backup/<timestamp>/`, never deleted. Why each tool was chosen: [RECOMMENDATIONS.md](RECOMMENDATIONS.md). Cheat sheets with practice exercises: [GETTING_STARTED.md](GETTING_STARTED.md).

## Contents

- [Layout](#layout)
- [Install](#install)
- [After install: manual steps](#after-install-manual-steps)
- [Getting started](#getting-started)
- [Maintenance](#maintenance)
- [Teardown](#teardown)

## Layout

| Path | Purpose |
| --- | --- |
| `setup.sh` / `teardown.sh` | Entry points. Accept `--dry-run`, `-y`, and optional step names |
| `Brewfile` | Every formula and cask. Source of truth for installed software |
| `lib/*.sh` | One idempotent script per step (`common.sh` holds shared helpers) |
| `GETTING_STARTED.md`, `docs/getting-started/` | Cheat sheets per tool |
| `RECOMMENDATIONS.md` | Rationale for every tool and setting |
| `dotfiles/` | Mirrors `~`; linked into `$HOME` with [GNU Stow](https://www.gnu.org/software/stow/) |
| `dotfiles/.zshrc` | zsh + Oh My Zsh, fzf, zoxide, direnv, starship, fnm. No secrets |
| `dotfiles/.gitconfig`, `.config/git/ignore` | Git defaults (delta, rebase pull, zdiff3, rerere) and a global ignore for editor/OS files only |
| `dotfiles/.config/ghostty/` | Ghostty config + `vscode-dark` theme; attaches to tmux session `CER` |
| `dotfiles/.tmux.conf` | tmux config, tpm plugins, project switcher |
| `dotfiles/.config/nvim/` | Neovim 0.12 + lazy.nvim, see its [README](dotfiles/.config/nvim/README.md) and [guide](dotfiles/.config/nvim/nvim-config-guide.md) |
| `dotfiles/.config/starship.toml` | Prompt |
| `dotfiles/.local/bin/tmux-sessionizer` | fuzzy project switcher (`prefix + f`) |

Because files are symlinks, editing `~/.zshrc` edits this repo. Commit from here.

## Install

```sh
git clone <this repo> ~/dev/per/dot && cd ~/dev/per/dot
./setup.sh --dry-run     # preview every command
./setup.sh               # run everything
```

Run only some steps (order shown is the default order):

```sh
./setup.sh mac           # software update, Xcode CLT, macOS defaults (key repeat, Finder, Dock)
./setup.sh brew          # install Homebrew, then `brew bundle` from the Brewfile
./setup.sh shell         # Oh My Zsh, zsh plugins, tmux plugin manager
./setup.sh dotfiles      # back up conflicts, then stow ./dotfiles into ~
./setup.sh lang          # Node 24 (fnm + corepack), Python 3.13 + ruff/pyright/pre-commit (uv), Rust stable + clippy/rustfmt/rust-analyzer
./setup.sh ssh           # ed25519 key + ssh config only if no ed25519 key exists; tightens ~/.ssh and ~/.certs permissions
```

Flags: `--dry-run` prints commands only, `-y` skips confirmation prompts. `INSTALL_ROSETTA=1 ./setup.sh mac` also installs Rosetta.

## After install: manual steps

1. **Secrets.** `~/.secrets.zsh` (chmod 600, created for you, never committed) is sourced by `~/.zshrc`. Put tokens, registry credentials and `NODE_EXTRA_CA_CERTS` there, ideally read from the Keychain:

   ```sh
   security add-generic-password -a "$USER" -s artifactory -w        # store (prompts for the secret)
   export ARTIFACTORY_PASSWORD="$(security find-generic-password -s artifactory -w)"   # in ~/.secrets.zsh
   ```

2. Open Ghostty, then in tmux press `prefix + I` (`Ctrl-b`, then Shift-i) to install plugins.
3. Run `nvim`; lazy.nvim and Mason install everything. Check with `:checkhealth`. Authenticate Copilot with `:Copilot auth`.
4. `gh auth login` (SSH protocol).
5. Optional SSH-signed commits: see the comment block in `dotfiles/.gitconfig`.
6. The `[includeIf]` blocks in `.gitconfig` expect `~/.gitconfig-<identity>` files with `user.name`/`user.email` per `~/dev/<group>/` directory. Create them on each machine.

## Getting started

Short cheat sheets with daily commands, a hands-on practice and links to official docs. Start with [GETTING_STARTED.md](GETTING_STARTED.md):

| Guide | Covers |
| --- | --- |
| [Homebrew](docs/getting-started/homebrew.md) | install, update, Brewfile |
| [Shell](docs/getting-started/shell.md) | zsh, fzf, zoxide, ripgrep, fd, bat, eza, jq, direnv |
| [Git](docs/getting-started/git.md) | everyday git, fixup/rebase, worktrees, delta, lazygit, gh |
| [tmux & Ghostty](docs/getting-started/tmux-ghostty.md) | sessions, panes, project switcher, key map |
| [Neovim](docs/getting-started/neovim.md) | navigation, LSP, search, tests, debugging |
| [Node & TypeScript](docs/getting-started/node-typescript.md) | fnm, Corepack, pnpm, tsx, Vitest, bun |
| [Python](docs/getting-started/python.md) | uv, ruff, pyright, pytest |
| [Rust](docs/getting-started/rust.md) | rustup, cargo, clippy, nextest, bacon |
| [Docker & Postgres](docs/getting-started/docker-postgres.md) | Compose, psql, throwaway databases |
| [Task & HTTP tools](docs/getting-started/tasks-http.md) | just, watchexec, hyperfine, httpie/xh |

## Maintenance

Weekly:

```sh
brew update && brew upgrade && brew autoremove && brew cleanup
rustup update && uv self update && fnm install --lts
nvim --headless "+Lazy! sync" +qa            # then :MasonUpdate inside nvim
```

After editing a config, apply it: `reload` (zsh), `prefix r` (tmux), ⌘⇧, (Ghostty). Re-running `./setup.sh dotfiles` is safe and picks up newly added files.

## Teardown

```sh
./teardown.sh --dry-run
./teardown.sh                  # ssh -> dotfiles -> shell -> brew
./teardown.sh dotfiles         # or a single step
```

Teardown unlinks the dotfiles, removes Oh My Zsh and tmux plugins, the managed `~/.ssh/config` block and every formula/cask listed in the Brewfile. It never deletes SSH keys, `~/.secrets.zsh` or `~/.dotfiles_backup`.
