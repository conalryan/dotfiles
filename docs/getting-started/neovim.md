# Neovim

Config: `~/.config/nvim` (from `dotfiles/.config/nvim`). `<leader>` = Space; press it and wait to see which-key hints. Full reference: [config README](../../dotfiles/.config/nvim/README.md) and [guide](../../dotfiles/.config/nvim/nvim-config-guide.md).

First run: `nvim`, wait for lazy.nvim and Mason, then `:checkhealth`. Authenticate Copilot with `:Copilot auth`.

## Move and edit

| Keys | Action |
| --- | --- |
| `h j k l`, `w b e`, `0 ^ $`, `gg G`, `{ }`, `%` | basic motions |
| `Ctrl-d` / `Ctrl-u` | half page down / up |
| `s` + 2 chars | Flash: jump anywhere visible |
| `ciw` · `dap` · `yi"` · `vi(` | change word · delete paragraph · yank in quotes · select in parens |
| `.` · `u` / `Ctrl-r` | repeat · undo / redo (undo is persistent) |
| `qa` … `q` · `@a` | record / play macro |
| `sa` · `sd` · `sr` | surround add / delete / replace (`saiw"`) |
| `gc` / `gcc` | comment selection / line |
| `:%s/old/new/gc` | replace with confirmation (live preview) |
| `Ctrl-o` / `Ctrl-i` | jump back / forward |

## Find and navigate

| Keys | Action |
| --- | --- |
| `<leader>ff` / `fg` / `fb` / `fh` | files / live grep / buffers / help |
| `<leader>e` | Neo-tree explorer (Space or Enter opens, `-` parent, `H` hidden, `?` help) |
| `<leader>o` | Oil: edit the directory as text (rename/delete lines, `:w` applies) |
| `gd` `gD` `gi` `gr` `K` | definition / declaration / implementation / references / hover |
| `]d` `[d` · `<leader>d` · `<leader>xx` | next/prev diagnostic · float · list |
| `<leader>Ss` | restore the session for this directory |

## Code

| Keys | Action |
| --- | --- |
| `<leader>rn` / `<leader>ca` | rename symbol / code action (imports, quick fixes) |
| `<leader>f` | format (also on save) |
| `<leader>tn` `tf` `tl` `ts` `to` | test nearest / file / last / summary / output (pytest, vitest) |
| `:RustLsp runnables` · `testables` · `expandMacro` | Rust actions |
| `<leader>Db` `Dc` `Di` `Do` `DO` `Dt` `Du` | breakpoint / continue / into / over / out / stop / UI |
| `<leader>gg` · `]h` `[h` · `<leader>hs` `hr` `hp` | Fugitive status · hunk nav · stage / reset / preview hunk |
| `<leader>tt` | terminal pane |
| `<C-y>` (insert) · `<leader>ac` | accept Copilot · Copilot Chat |

Maintenance: `:Lazy` (plugins), `:Mason` (LSP/DAP tools), `:LspInfo`, `:checkhealth`.

## Practice (10 min)

```sh
cd "$(mktemp -d)" && git init -q && cat > calc.py <<'EOF'
def add(a, b):
    return a + b

def main():
    print(add(1, 2))
    print(add(3, 4))

main()
EOF
nvim calc.py
```

1. `<leader>ff` → type `calc` → Enter. `<leader>fg` → search `add`.
2. Put the cursor on `add` in `main`, press `gd` (jump to definition), `Ctrl-o` (back), `gr` (all references), `K` (hover).
3. `<leader>rn` → `plus` → Enter: renames every usage. `u` to undo.
4. `s` then two letters to jump to `print`. `ciw`, type `log`, `Esc`, `u`.
5. `:%s/plus/add/gc` and answer `y`/`n`/`a`.
6. `<leader>f` formats; `<leader>w` saves; `<leader>hp` previews a changed hunk; `<leader>gg` shows Git status.
7. `:Tutor` is a 30-minute interactive Vim lesson worth doing once.

## Learn more

- [Neovim docs](https://neovim.io/doc/user/) (`:help <topic>`, `:help lua-guide`) · [Vim cheat sheet](https://vim.rtorr.com/)
- [lazy.nvim](https://lazy.folke.io/) · [Mason](https://github.com/mason-org/mason.nvim) · [Telescope](https://github.com/nvim-telescope/telescope.nvim) · [Flash](https://github.com/folke/flash.nvim) · [oil.nvim](https://github.com/stevearc/oil.nvim)
- [rustaceanvim](https://github.com/mrcjkb/rustaceanvim) · [neotest](https://github.com/nvim-neotest/neotest) · [nvim-dap](https://github.com/mfussenegger/nvim-dap) · [mini.surround](https://github.com/echasnovski/mini.surround)
