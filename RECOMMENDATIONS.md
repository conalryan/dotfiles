# Machine Setup Rationale

What this setup installs and configures on a new Apple Silicon Mac for a senior fullstack engineer working in **TypeScript, Python and Rust**, and why each piece was chosen. Install steps are in [README.md](README.md); per-tool cheat sheets are in [GETTING_STARTED.md](GETTING_STARTED.md).

## Principles

1. **Reproducible.** One `Brewfile` lists all software, `dotfiles/` is symlinked into `~`, and every script is idempotent with `--dry-run`. A new Mac is one command away.
2. **Fast.** Shell start-up stays near 0.1 s; tools are Rust/Go native where a faster equivalent exists (`rg`, `fd`, `eza`, `bat`, `uv`, `ruff`).
3. **Keyboard-first and terminal-centric.** Ghostty + tmux + Neovim, with VS Code as the GUI fallback.
4. **One tool per job.** One version manager per language, one Docker runtime, one formatter per file type.
5. **Secrets stay out of the repo.** Machine-local values live in `~/.secrets.zsh` (chmod 600) or the macOS Keychain.
6. **Per-project pinning.** Runtimes and tool versions are declared in each repo (`.node-version`, `packageManager`, `uv.lock`, `rust-toolchain.toml`), not globally.

## Package management

| Choice | Why |
| --- | --- |
| **Homebrew + `Brewfile`** | Standard macOS package manager; `brew bundle` makes the machine declarative and diff-able. |
| **GNU Stow** | Symlinks `dotfiles/` into `~`, so editing `~/.zshrc` edits the repo. Dry-runnable and trivially reversible. |
| **`--no-folding` Stow mode** | Links individual files, so directories such as `~/.config` stay real and other apps can keep writing to them. |

## Terminal

| Tool | Why |
| --- | --- |
| **Ghostty** | GPU-rendered, native macOS terminal with sensible defaults and tiny config. Shell integration (`ssh-env`, `ssh-terminfo`, `sudo`, `title`) makes remote sessions and prompts work without hacks. A drop-down quick terminal is one keybind away. |
| **tmux** | Persistent sessions that survive terminal restarts, splits and windows. `tmux-resurrect` + `tmux-continuum` restore layouts after a reboot. |
| **tmux-sessionizer** (`prefix + f`) | Jump between projects under `~/dev/*/*` with fzf; one tmux session per repo. |
| **vim-tmux-navigator** | `Ctrl-h/j/k/l` moves across Neovim splits and tmux panes as one surface. |
| **Ghostty keybinds → tmux** | ⌘T/⌘D/⌘W behave like a normal macOS terminal while tmux does the work. |
| **Fira Code Nerd Font** | Ligatures plus the icon glyphs used by eza, Neovim and starship. |
| **Option-as-Alt** | Required for Meta keybindings in Neovim and tmux. |

## Shell

| Choice | Why |
| --- | --- |
| **zsh** | macOS default; no switch cost. |
| **Oh My Zsh** (`git`, `docker`, `gh` plugins) | Cheap, well-maintained completions and aliases. Plugins are loaded by name, so there is no manual sourcing. |
| **zsh-autosuggestions / history-substring-search / syntax-highlighting** | Fish-like usability in zsh. Syntax highlighting is loaded last, as it requires. |
| **starship** | Fast cross-shell prompt that shows git state and the active Node/Python/Rust version. Falls back to a built-in theme when absent. |
| **fzf** | Fuzzy history (`Ctrl-R`), files (`Ctrl-T`) and directories (`Alt-C`); the foundation for most interactive workflows. |
| **zoxide** | `z foo` jumps to frecent directories; far fewer `cd ../../..`. |
| **direnv** | Per-project environment variables loaded on `cd`, kept out of the global shell. |
| **100k shared history, de-duplicated** | Long-term recall across tmux panes. |
| **Guarded tool init** | Every `eval "$(tool init)"` is wrapped in `command -v`, so a missing tool never breaks the shell. |
| **`typeset -U path`** | Prevents PATH duplicates; Homebrew's `/opt/homebrew` comes first. |

## CLI tools

| Tool | Replaces | Why |
| --- | --- | --- |
| `ripgrep` (`rg`) | grep/ack | Fastest recursive search; honours `.gitignore`; the engine behind Telescope live grep. |
| `fd` | find | Simple syntax, sane defaults, feeds fzf. |
| `bat` | cat | Syntax highlighting and git gutter; used as fzf previewer. |
| `eza` | ls/tree | Git-aware listings, icons, `--tree`. |
| `jq` / `yq` | sed on JSON/YAML | Query and edit structured data from the shell. |
| `git-delta` | git's pager | Syntax-highlighted, navigable diffs. |
| `lazygit` | `git add -p` + `rebase -i` UI | Fastest way to stage hunks, fixup, rebase and resolve conflicts. |
| `gh` | browser for PRs | Create, check out and review PRs, watch CI runs, call the API. |
| `just` | Makefile for tasks | One `justfile` gives every repo the same `just test / lint / dev` surface across TS, Python and Rust. |
| `watchexec` | ad-hoc watch scripts | Re-run any command on file change. |
| `hyperfine` | `time` | Statistically sound command benchmarking. |
| `httpie` / `xh` | curl | Readable HTTP requests and responses. |
| `dust`, `btop`, `htop`, `tokei`, `tlrc` | du, top, cloc, man | Disk usage, process monitor, code statistics, practical man-page examples. |
| `shellcheck`, `shfmt`, `stylua`, `actionlint` | — | Linters/formatters for shell, Lua (Neovim config) and GitHub Actions; used by Neovim's conform/nvim-lint. |
| `git-lfs`, `git-filter-repo` | — | Large files and history rewriting when needed. |
| `rsync`, `unzip`, `make` | — | Newer/complete versions of base utilities; `make` builds telescope-fzf-native. |

## Git

Configured in `dotfiles/.gitconfig`:

| Setting | Why |
| --- | --- |
| `pull.rebase = true`, `rebase.autostash`, `rebase.autosquash`, `rebase.updateRefs` | Linear history; `commit --fixup` + `rebase -i --autosquash` is the standard clean-up workflow; stacked branches update together. |
| `push.autoSetupRemote`, `push.followTags` | `git push` just works on a new branch; tags travel with commits. |
| `fetch.prune`, `fetch.pruneTags` | Remote-deleted branches/tags disappear locally. |
| `merge.conflictStyle = zdiff3` | Shows the common ancestor in conflicts; much easier to resolve. |
| `diff.algorithm = histogram`, `colorMoved`, `renames = copies` | More readable diffs; moved code is visible as moved. |
| `rerere` (+ `autoupdate`) | Git remembers conflict resolutions across rebases. |
| `branch.sort = -committerdate`, `column.ui`, `tag.sort = version:refname` | Recent branches first; compact lists; sane version ordering. |
| `commit.verbose` | Review the diff while writing the message. |
| `core.fsmonitor`, `untrackedCache` | Fast `git status` in large repos. |
| `core.pager = delta` | Readable diffs everywhere. |
| `help.autocorrect = prompt` | Offers the fix for a mistyped command. |
| `credential.helper = osxkeychain` + SSH via `gh` | No tokens in plain text. |
| `includeIf "gitdir:~/dev/<group>/"` | Correct name/email/key per organisation based purely on directory. |
| Aliases `shorty`, `lg`, `amend`, `pl`, `copl`, `cleanup` | Short status and graph; `pl` is `--force-with-lease` and refuses to run on `main`/`master`/`develop`/`release*`. |
| Global ignore in `~/.config/git/ignore` | Editor/OS noise only. Language ignores belong to each repo. |
| Optional SSH commit signing | Documented in `.gitconfig`; verifiable commits without GPG. |

## Languages

### TypeScript / Node

| Choice | Why |
| --- | --- |
| **fnm** | Fastest Node version manager; `--use-on-cd` switches on `.node-version`/`.nvmrc`/`engines`. Written in Rust. |
| **Node 24 (LTS)** as default | Current LTS; older versions installable per project. |
| **Corepack + pnpm** | The repo's `packageManager` field pins the package manager version for everyone. pnpm is fast, disk-efficient and strict about dependencies. |
| **bun** | Fast runtime/test runner/installer for scripts and greenfield tools. |
| **tsx** (`pnpm dlx tsx`) | Run TypeScript files directly. |
| **Vitest** | Fast Vite-based test runner; Jest-compatible API; has a Neovim adapter. |
| **oxlint / oxfmt / Prettier / ESLint** | Prettier is the formatter of record (Oxfmt as fallback); oxlint gives instant lint feedback; ESLint LSP covers project rules. |
| **Biome** | Optional single-binary lint+format for new projects. |

### Python

| Choice | Why |
| --- | --- |
| **uv** | One fast tool for Python versions, virtualenvs, dependencies, lockfiles, scripts and global CLIs. Replaces pyenv, pip, venv, pip-tools, pipx and most of poetry. |
| **ruff** | Linter, import sorter and formatter in one; milliseconds per run. Also an LSP. |
| **pyright** | Fast, strict type checker and the best Neovim hover/completion experience. |
| **pytest** | De-facto test framework; neotest adapter included. |
| **pre-commit** | Runs ruff/format/type checks before every commit. |
| **Python 3.13 via `uv python install`** | Interpreter is project-local and reproducible; the system Python is never touched. |

### Rust

| Choice | Why |
| --- | --- |
| **rustup** | Official toolchain manager; per-project pinning via `rust-toolchain.toml`. Also provides `rust-analyzer`, `clippy`, `rustfmt`. |
| **clippy (as check command)** | rust-analyzer runs clippy on save for idiomatic-code feedback. |
| **cargo-nextest** | Faster, cleaner test runner with per-test isolation and retries. |
| **cargo-llvm-cov** | Accurate coverage without extra setup. |
| **bacon** | Background `check`/`test`/`clippy` TUI; the tightest feedback loop. |
| **cargo-watch / watchexec** | Re-run on change. |
| **cargo-deny / cargo-audit** | Licence, duplicate-dependency and vulnerability checks for supply-chain hygiene. |
| **cargo-machete / cargo-expand** | Find unused dependencies; inspect macro output. |
| **cargo-binstall** | Install prebuilt cargo tools in seconds instead of compiling. |
| **sccache** | Compiler cache; enabled automatically as `RUSTC_WRAPPER` when present. |

## Editor: Neovim 0.12 (+ VS Code)

| Piece | Why |
| --- | --- |
| **lazy.nvim** + committed `lazy-lock.json` | Lazy-loaded plugins and reproducible versions. |
| **Native LSP** (`vim.lsp.config/enable`) via nvim-lspconfig + Mason | No framework; servers for TypeScript (`ts_ls`), Angular, ESLint, Python (`pyright` + `ruff`), HTML/CSS, Markdown and Bash. Inlay hints on. |
| **rustaceanvim + crates.nvim** | Best Rust experience: runnables, debuggables, macro expansion, Cargo.toml version hints. `rust-analyzer` comes from rustup so it always matches the toolchain. |
| **conform + nvim-lint** | Format-on-save and lint diagnostics using the project's own tools. |
| **Treesitter + treesitter-context** | Accurate highlighting and a sticky scope header in long functions. |
| **Telescope (fzf-native)** | Files, grep, buffers, help. |
| **Neo-tree + oil.nvim** | Tree browsing plus "edit the filesystem as a buffer". |
| **nvim-dap (+ UI)** | One debugger UI for Node/Chrome (js-debug), Python (debugpy) and Rust (codelldb). |
| **neotest** (pytest, vitest) | Run the nearest test or file without leaving the editor. |
| **flash, mini.surround, autopairs, built-in `gc`** | Fast motion and editing with few plugins. |
| **gitsigns + fugitive** | Inline hunks and a Git workflow in the editor. |
| **Copilot + Copilot Chat** | Inline suggestions and repo-aware chat. |
| **Trouble, todo-comments, which-key, lualine, persistence** | Diagnostics list, TODO search, key discovery, status line and session restore. |
| **VS Code Dark theme** | Matches Ghostty, tmux and the GUI editor so context switches are visually quiet. |
| **Options** (`undofile`, no swapfile, `confirm`, `inccommand=split`, visible whitespace, rounded borders) | Safe, undoable editing with fewer interruptions. |
| **VS Code** (installed) | For pair-programming, notebooks and extensions without a Neovim equivalent. |

## Containers and data

| Choice | Why |
| --- | --- |
| **Docker Desktop** | Standard runtime with Compose v2; one runtime only, to avoid socket conflicts. |
| **PostgreSQL 18 (Homebrew)** | Native `psql` client and an optional local server. Prefer Compose for per-project databases. |
| **DBeaver Community** | Free, cross-database GUI. |
| **OpenTofu** | Open-source Terraform-compatible IaC CLI. |
| **Bruno** | File-based, git-friendly API client. |

## Security practices

| Practice | Why |
| --- | --- |
| **ed25519 SSH keys** (`ssh-keygen -t ed25519 -a 100`) | Small, fast, modern; one key per identity, selected per host with `IdentitiesOnly yes`. |
| **`UseKeychain` + `AddKeysToAgent`** | Passphrase stored in the macOS Keychain; no repeated prompts. |
| **`~/.secrets.zsh` (chmod 600) and Keychain lookups** | Tokens are read from the Keychain with `security find-generic-password` and never committed. |
| **`~/.ssh` 700, private keys/certs 600** | Standard least-privilege permissions, enforced by `lib/ssh_setup.sh`. |
| **FileVault and the macOS firewall on** | Disk encryption and inbound filtering. |
| **`cargo-deny`, `cargo-audit`, `pnpm audit`, `uvx pip-audit`** | Dependency vulnerability checks per ecosystem. |

## macOS settings

Applied by `lib/mac_setup.sh`:

| Setting | Why |
| --- | --- |
| `KeyRepeat=2`, `InitialKeyRepeat=15` | Fast cursor movement in editors. |
| `ApplePressAndHoldEnabled=false` | Holding `j` repeats instead of showing an accent popup. |
| Disable auto-correct, smart quotes and smart dashes | They corrupt code and commands pasted into text fields. |
| Show all file extensions, hidden files, path bar; folders first | Finder shows what is really on disk. |
| `DSDontWriteNetworkStores` | No `.DS_Store` files on network volumes. |
| Dock auto-hide, no recents | More screen space, less clutter. |
| Xcode Command Line Tools | Compiler, `git`, `make` required by Homebrew and native modules. |

## Apps

| App | Why |
| --- | --- |
| **Raycast** | Launcher, clipboard history, window commands and snippets. |
| **Rectangle** | Keyboard window tiling. |
| **Stats** | Menu-bar CPU/memory/network. |
| **Firefox + Chrome** | Two engines for cross-browser testing; Chrome DevTools and Firefox for daily use. |
| **Slack, Figma, Obsidian, Spotify** | Communication, design hand-off, notes, focus music. |
| **Google Drive, Sync** | Document storage and backup. |
| **Optional:** 1Password CLI, KeyCastr, Zed | Secret management, screen-cast key overlay, fast GUI editor (commented out in the `Brewfile`). |

## Considered but not included

| Tool | Reason |
| --- | --- |
| **mise** | Would unify fnm, uv python, rustup pins and direnv, but each of those is already the best tool for its language and has native per-project files. |
| **pyenv / poetry / pipx / nvm / volta** | Covered by uv and fnm. |
| **Deno** | Add per project if needed. |
| **blink.cmp, snacks.nvim, fzf-lua** | Equivalent alternatives to nvim-cmp/Telescope; no functional gain worth the churn. |
| **Starship-only (no Oh My Zsh)** | Oh My Zsh is fast enough (< 0.15 s start-up) and provides the plugin loader. |

## Suggested order of setup

1. `./setup.sh --dry-run`, then `./setup.sh` (system, Homebrew, shell, dotfiles, languages, SSH).
2. Add secrets to `~/.secrets.zsh`; run `gh auth login`.
3. Open Ghostty, `prefix + I` in tmux, then `nvim` and wait for lazy.nvim/Mason.
4. Work through [GETTING_STARTED.md](GETTING_STARTED.md).
