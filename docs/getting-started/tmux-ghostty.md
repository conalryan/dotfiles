# tmux & Ghostty

Ghostty opens and attaches to tmux session `CER` (created if missing). ⌘ shortcuts are mapped to tmux so it feels like a normal terminal. Config: `~/.config/ghostty/config`, `~/.tmux.conf`.

Prefix = `Ctrl-b` (press, release, then the key).

## Windows, panes, sessions

| Action | Keys | Ghostty shortcut |
| --- | --- | --- |
| New window / next / previous | `prefix c` / `n` / `p` | ⌘T / ⌘⇧] / ⌘⇧[ |
| Rename window / session | `prefix ,` / `prefix $` | |
| Split side-by-side / stacked (same directory) | `prefix %` / `prefix "` | ⌘D / ⌘⇧D |
| Move between panes (also Neovim splits) | `Ctrl-h/j/k/l` or mouse | |
| Zoom pane on/off | `prefix z` | |
| Resize pane | `prefix` + hold `Ctrl` + arrow | |
| Close pane | `Ctrl-d` or `prefix x` | ⌘W |
| Project switcher (fzf over `~/dev/*/*`) | `prefix f` | |
| Session / window tree | `prefix s` / `prefix w` | |
| Detach | `prefix d` | |
| Copy mode (vi keys) | `prefix [`, move, `v` select, `y` copy | |
| Reload config / install plugins | `prefix r` / `prefix I` | |
| Save / restore layout | `prefix Ctrl-s` / `prefix Ctrl-r` (auto via continuum) | |

Outside tmux: `tmux ls`, `tmux new -s api`, `tmux attach -t api`, `tmux kill-session -t api`.

## Ghostty

| Shortcut | Action |
| --- | --- |
| ⌘, / ⌘⇧, | open config / reload config |
| ⌘K | clear screen |
| ⌘+ / ⌘- / ⌘0 | font size bigger / smaller / reset |
| ⌘⇧P | command palette |
| Ctrl + backtick | drop-down quick terminal (global) |

CLI: `ghostty +list-themes`, `+list-fonts`, `+list-keybinds`, `+show-config`, `+validate-config`.

Mouse works everywhere; text selected is copied to the clipboard (`copy-on-select`).

## Practice (5 min)

1. Open Ghostty. You are in `CER`, window 1.
2. `⌘D` to split, `⌘⇧D` to split again; hop between panes with `Ctrl-j` / `Ctrl-k`; `prefix z` to zoom, again to unzoom.
3. `⌘T` for a new window, run `prefix ,` and name it `api`. Switch with `⌘⇧]` / `⌘⇧[`.
4. `prefix f`, pick a project; a new session opens in that directory. Jump back with `prefix s`.
5. `prefix d` to detach, then `tmux ls` and `tmux attach -t CER`; your layout is intact.
6. Copy mode: `prefix [`, move with `k`, press `v`, move, `y`; paste anywhere with ⌘V.

## Learn more

- [tmux wiki](https://github.com/tmux/tmux/wiki) · [tmux manual](https://man.openbsd.org/tmux.1) · [tpm](https://github.com/tmux-plugins/tpm) · [resurrect](https://github.com/tmux-plugins/tmux-resurrect) · [continuum](https://github.com/tmux-plugins/tmux-continuum)
- [Ghostty docs](https://ghostty.org/docs) · [config reference](https://ghostty.org/docs/config/reference) · [keybindings](https://ghostty.org/docs/config/keybind)
