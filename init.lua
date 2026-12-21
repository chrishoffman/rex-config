-- Rex config, shared across machines (keep ~/.config/rex in git; see README.md).
--   shift+cmd+k   Worktrees…  pick or create a worktree; opens a Claude | top / shell tab
--   shift+cmd+e   Edit…       fresh in a floating pane, in the focused pane's directory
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
