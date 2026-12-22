# rex-config

My [Rex](https://www.superlogical.com/rex) config, shared across machines. It is
[rex-workspaces](https://github.com/babarot/rex-workspaces) with its defaults: one session
per repo, and one tab per worktree with Claude Code on the left half,
[rexdiff](https://github.com/rednafi/rexdiff) top right (a shell until it's installed), and a
shell bottom right.

| Key | Does |
|---|---|
| `cmd+n` | Pick a repo (anything under `~/code` with a `.git`): go to its session, open one of its worktrees, or type a name for a new one |
| `ctrl+cmd+n` | New worktree of the repo you're in, in a tab of its own |

Worktrees go in `~/.rex/worktrees/<owner>/<repo>/<id>`, each on its own branch. When you close
a worktree's tab, the worktree is removed, but only once nothing is uncommitted and its
commits are on another branch or a remote. Otherwise it's kept and you get a notification
saying why.

## New machine

```sh
git clone https://github.com/chrishoffman/rex-config ~/.config/rex
cd ~/.config/rex && ./install.sh
```

`install.sh` installs rex-workspaces and rexdiff with Homebrew (trusting rexdiff's tap), runs
`rexdiff install`, and links the rex-workspaces skill into `~/.claude/skills`. It also turns off Claude's Rex
session naming inside worktrees, because rex-workspaces finds a repo's session by its name.

## This machine only

Put options for one machine in `local.lua` (git ignores it; start from `local.lua.example`).
It returns rex-workspaces setup options that replace the ones in `init.lua`, such as which
repos the picker offers.
