# Shell (zsh + CLI tools)

Config: `~/.zshrc` (from `dotfiles/.zshrc`). Reload with `reload`. Local-only values go in `~/.secrets.zsh` or `~/.zshrc.local`.

## Navigation and history

| Command | What it does |
| --- | --- |
| `z <part>` / `zi` | zoxide: jump to a frequently used directory / pick interactively |
| `Ctrl-R` | fuzzy search history (fzf) |
| `Ctrl-T` | fuzzy-insert a file path |
| `Alt-C` | fuzzy `cd` into a subdirectory |
| `↑` / `↓` | search history by what you already typed |
| `→` | accept the grey autosuggestion |
| `ll`, `lt`, `l` | eza: long list with git status / tree (2 levels) / one-per-line with hidden files |

Aliases: `lg` lazygit · `v` nvim · `p` pnpm · `dc` docker compose · `g` git (plus the Oh My Zsh git shortcuts, see the [Git guide](git.md)) · `reload` restart zsh.

Helpers: `port 3000` shows the process listening on a port (for `EADDRINUSE`; then `kill <PID>`). Start a command with a space to keep it out of history. `uv` and Docker/gh commands tab-complete.

## Search and inspect

```sh
rg "TODO" -t ts                   # search contents, TypeScript files only
rg -l "useState" -g '*.tsx'       # only filenames, glob filter
rg -n -C2 "fn main"               # line numbers + 2 lines of context
rg --files | rg config            # list files, then filter names
fd '\.test\.ts$'                  # find files by regex
fd -e py -x wc -l                 # run a command per match (-x)
bat src/main.rs                   # cat with syntax highlighting (alias: cat)
fzfp                              # fzf with a bat preview (alias)
```

## Structured data

```sh
curl -s https://api.github.com/repos/neovim/neovim | jq '{name, stars: .stargazers_count}'
jq -r '.dependencies | keys[]' package.json       # list dependency names
jq '.scripts' package.json
yq '.services | keys' docker-compose.yml          # same idea for YAML
```

## Per-project environment (direnv)

```sh
echo 'export APP_ENV=dev' > .envrc && direnv allow     # loads on cd, unloads on leave
direnv deny                                              # stop trusting this .envrc
```

Add `.envrc` and `.env*` to the repo's `.gitignore` when they hold secrets.

## Practice (5 min)

```sh
cd "$(mktemp -d)" && mkdir -p src && cd src
printf 'const a = 1; // TODO fix\n' > a.ts
printf 'export const b = 2;\n' > b.tsx
printf '{"name":"demo","dependencies":{"react":"19","zod":"4"}}' > ../package.json

rg TODO                            # finds a.ts:1
rg -l "export" -g '*.tsx'          # b.tsx
fd -e ts                           # a.ts
jq -r '.dependencies | keys[]' ../package.json    # react, zod
printf 'apple\nbanana\ncherry\n' | fzf --filter=an  # banana
eza --tree ..                      # tree view
```

Then try `Ctrl-R` and type part of an old command; run `z src` after visiting a few directories.

## Learn more

- [ripgrep guide](https://github.com/BurntSushi/ripgrep/blob/master/GUIDE.md) · [fd](https://github.com/sharkdp/fd) · [bat](https://github.com/sharkdp/bat) · [eza](https://github.com/eza-community/eza)
- [fzf](https://github.com/junegunn/fzf) · [zoxide](https://github.com/ajeetdsouza/zoxide) · [direnv](https://direnv.net/)
- [jq manual](https://jqlang.github.io/jq/manual/) · [yq](https://mikefarah.gitbook.io/yq/)
- [Oh My Zsh wiki](https://github.com/ohmyzsh/ohmyzsh/wiki) · [starship config](https://starship.rs/config/) · [zsh docs](https://zsh.sourceforge.io/Doc/)
