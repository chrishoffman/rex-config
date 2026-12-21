-- Rex config, shared across machines (keep ~/.config/rex in git; see README.md).
--   shift+cmd+b   New worktree off the latest main of the repo you're in
--   shift+cmd+k   Worktree picker (ctrl-n new, ctrl-x remove, ctrl-d clean up merged)
--   shift+cmd+x   Done with this worktree: remove it and close the tab
--   shift+cmd+e   fresh in a floating pane, in the focused pane's directory
-- Layout and pane settings live in rex-wt.conf.

local HOME = os.getenv("HOME")
local DIR = HOME .. "/.config/rex"
local REX_WT = DIR .. "/bin/rex-wt"

-- Opens the worktree picker floating over the tab you're in.
-- It closes when you pick something, or stays to show a message.
-- (A new tab doesn't work here: the app doesn't switch to tabs opened from a key action.)
rex.action{
  name = "worktrees",
  title = "Worktrees…",
  run = function(ctx, args)
    rex.exec{ REX_WT, "pick-float", ctx.block_id }
  end,
}
rex.bind("shift+cmd+k", "worktrees")

-- Asks for a branch name, then creates a worktree off the latest main of the repo
-- you're in (from the focused pane's directory, or the session's name) and opens its tab.
rex.action{
  name = "new_worktree",
  title = "New Worktree off main…",
  run = function(ctx, args)
    rex.exec{ REX_WT, "new-float", ctx.block_id }
  end,
}
rex.bind("shift+cmd+b", "new_worktree")

-- Done with this worktree: shows its status and PR, then after you confirm removes the
-- worktree and closes the tab. Deletes the branch too if its PR merged.
rex.action{
  name = "done_worktree",
  title = "Done with Worktree…",
  run = function(ctx, args)
    rex.exec{ REX_WT, "done-float", ctx.block_id }
  end,
}
rex.bind("shift+cmd+x", "done_worktree")

-- Opens fresh in a floating pane over the tab, in the focused pane's directory.
-- Quit fresh and the float goes away.
rex.action{
  name = "edit",
  title = "Edit in fresh",
  run = function(ctx, args)
    rex.exec{ REX_WT, "edit", ctx.block_id }
  end,
}
rex.bind("shift+cmd+e", "edit")
