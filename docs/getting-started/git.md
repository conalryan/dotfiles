# Git

Config: `~/.gitconfig` (from `dotfiles/.gitconfig`). Defaults: pull rebases, push sets upstream, prune on fetch, zdiff3 conflicts, rerere, delta diffs, default branch `develop`.

## Daily commands

```sh
git shorty                       # status -sb
git sw -c feature/x              # new branch      (git sw - = previous branch)
git add -p                       # stage hunk by hunk
git commit                       # verbose: shows the diff in the editor
git amend                        # amend last commit, keep message
git pull                         # fetch + rebase
git push                         # first push sets upstream automatically
git pl                           # force-with-lease; refuses on main/master/develop/release*
git lg                           # graph log
git cleanup                      # delete local branches merged into the current one
git stash -u && git stash pop    # shelve work incl. untracked files
git reflog                       # find "lost" commits
```

Undo and inspect (aliases from `.gitconfig`):

```sh
git staged                       # diff of what is staged          git unstage <file>   # unstage a file
git uncommit                     # undo last commit, keep changes staged
git last                         # last commit with stats          git root             # repo root path
git fixup <sha>                  # commit --fixup (see workflow below)
```

Oh My Zsh git plugin shortcuts: `g`, `gst` (status), `gsw`/`gswc` (switch / create), `gaa` (add all), `gcmsg "msg"`, `gd`/`gds` (diff / staged), `gp`/`gl` (push / pull), `glol` (graph log), `grbi` (rebase -i), `gstp` (stash pop).

## Clean history workflow

```sh
git fixup <sha>                                   # tag a small fix for an earlier commit (commit --fixup)
git rebase -i --autosquash origin/develop         # fixups fold into place automatically
git rebase --continue | --abort                   # during conflicts
git pl                                            # publish the rewritten branch safely
```

## Investigation

```sh
git log -S'functionName' --oneline    # commits that added/removed a string
git log -p -- path/to/file            # history of one file
git blame -L 10,30 file               # who changed lines 10-30
git bisect start && git bisect bad && git bisect good <sha>   # then: git bisect run <test cmd>
git worktree add ../hotfix main       # second checkout without stashing
```

## Tools

| Tool | Use |
| --- | --- |
| `lazygit` (`lg`) | `space` stage, `c` commit, `A` amend, `i` interactive rebase, `f` fixup, `P` push, `?` help |
| `delta` | automatic pager; `n`/`N` jumps between files in a diff |
| `gh pr create --fill` | open a PR from the branch |
| `gh pr checkout <n>` · `gh pr view --web` · `gh pr checks --watch` | review / browse / watch CI |
| `gh run watch` · `gh run view --log-failed` | CI runs |
| `gh api repos/{owner}/{repo}/pulls --jq '.[].title'` | scripted API calls |

## Practice (5 min)

```sh
cd "$(mktemp -d)" && git init -b develop
echo one > a.txt && git add a.txt && git commit -m "feat: add a"

git sw -c feature/x
echo b > b.txt && git add b.txt && git commit -m "feat: add b"
echo c > c.txt && git add c.txt && git commit -m "feat: add c"

# fix a typo in b.txt and fold it into the "add b" commit
echo B > b.txt && git add b.txt
git fixup HEAD~1
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash develop   # non-interactive for the exercise
git lg                                                        # two commits, no fixup commit

git log -S'B' --oneline                                       # which commit introduced "B"
git sw develop && git merge --ff-only feature/x && git cleanup
git branch                                                    # feature/x is gone
```

Then run `lazygit` in the same repo and repeat the fixup with `f`.

## Learn more

- [Git reference](https://git-scm.com/docs) · [Pro Git book](https://git-scm.com/book) · [Oh Shit, Git!?!](https://ohshitgit.com/)
- [lazygit](https://github.com/jesseduffield/lazygit) · [delta](https://dandavison.github.io/delta/) · [GitHub CLI manual](https://cli.github.com/manual/)
