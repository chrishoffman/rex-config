# Rex config

One Rex **session per repo**, one **tab per worktree**. Each tab:

```
+------------------------+----------+
|                        |  status  |   top: live PR + CI + changes panel (REX_WT_TOP)
|      Claude Code       |          |
|                        +----------+
|                        |  shell   |
+------------------------+----------+
```

| Key | Does |
| --- | --- |
| `shift+cmd+b` | New worktree off the latest `origin/main` of the repo you're in. Asks for the branch name |
| `shift+cmd+k` | Worktree picker. `enter` opens or switches, `ctrl-n` new worktree off the selected row, `ctrl-x` remove, `ctrl-d` clean up merged |
| `shift+cmd+x` | Done with this worktree: shows status and PR, then removes the worktree and closes the tab (deletes the branch if the PR merged) |
| `shift+cmd+e` | `fresh` in a floating pane, in the focused pane's directory |

From a shell inside a repo: `rex-wt new`, `rex-wt BRANCH [BASE]`, `rex-wt rm BRANCH`, `rex-wt prune [--all]`, `rex-wt ls --all`.

Cleanup never touches a worktree with uncommitted or untracked changes (git refuses), and
only deletes a branch when GitHub says its PR merged, which also catches squash merges.

Settings are in `rex-wt.conf`. Put overrides for one machine in `rex-wt.local.conf`.

## New machine

```sh
git clone https://github.com/chrishoffman/rex-config ~/.config/rex
~/.config/rex/install.sh
```

Turn on Remote Control in Rex (Settings > General). Without it, tabs don't switch
automatically and the side panes keep the normal text size.

## One session per repo

Rex tells each Claude to rename its session after its task, which would split a repo across
sessions. `install.sh` changes the Rex hook in `~/.claude/settings.json` so Claude in rex-wt panes
(which have `REX_WT_REPO` set) leaves the session name alone. Claude elsewhere still names sessions.
If a repo session does get renamed, rex-wt finds it by its panes' directories and renames it back.

## Status panel

`bin/rex-wt-status` refreshes every 20 seconds (`REX_WT_STATUS_INTERVAL`) and shows the branch
against main, the branch's PR with its review state, CI checks (failing ones by name), and changed
files. Keys: `o` opens the PR, `r` refreshes, `q` quits to a shell.
