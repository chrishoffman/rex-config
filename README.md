# rex-config

My [Rex](https://www.superlogical.com/rex) config, shared across machines. It is
[rex-workspaces](https://github.com/babarot/rex-workspaces) with its defaults: one session
per repo, and one tab per worktree laid out as in its demo: Claude Code top left,
[rexdiff](https://github.com/rednafi/rexdiff) top right (a shell until it's installed), and a
shell across the bottom.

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

Then install rexdiff by hand (its tap needs `brew trust`):

```sh
brew tap rednafi/rexdiff https://github.com/rednafi/rexdiff
brew trust rednafi/rexdiff
brew install --cask rexdiff
rexdiff install
```

`install.sh` installs rex-workspaces with Homebrew. It also turns off Claude's Rex
session naming inside worktrees, because rex-workspaces finds a repo's session by its name.
