# Rex config

One Rex **session per repo**, one **tab per worktree**. Each tab:

```
+------------------------+----------+
|                        |   top    |   top: REX_WT_TOP (shell, lazygit, gh dash…)
|      Claude Code       |          |
|                        +----------+
|                        |  shell   |
+------------------------+----------+
```

| Key | Does |
| --- | --- |
| `shift+cmd+k` | Worktree picker. `enter` opens or switches, `ctrl-n` creates a worktree, `ctrl-x` removes one |
| `shift+cmd+e` | `fresh` in a floating pane, in the focused pane's directory |

From a shell inside a repo: `rex-wt BRANCH [BASE]`, `rex-wt rm BRANCH`, `rex-wt ls --all`.

Settings are in `rex-wt.conf`. Put overrides for one machine in `rex-wt.local.conf`.

## New machine

```sh
git clone https://github.com/chrishoffman/rex-config ~/.config/rex
~/.config/rex/install.sh
```

Turn on Remote Control in Rex (Settings > General). Without it, tabs don't switch
automatically and the side panes keep the normal text size.
