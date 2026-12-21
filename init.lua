-- Rex config, shared across machines (keep ~/.config/rex in git; see README.md).
--   shift+cmd+k   Worktrees…  pick or create a worktree; opens a Claude | top / shell tab
--   shift+cmd+e   Edit…       fresh in a floating pane, in the focused pane's directory
-- Layout and pane settings live in rex-wt.conf.

local HOME = os.getenv("HOME")
local DIR = HOME .. "/.config/rex"
local REX_WT = DIR .. "/bin/rex-wt"

-- Actions run without your shell's PATH, so find rex explicitly.
local function exists(p) local f = io.open(p) if f then f:close() return true end return false end
local REX = "rex"
for _, p in ipairs{
  HOME .. "/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex",
  "/opt/homebrew/bin/rex", "/usr/local/bin/rex", HOME .. "/.local/bin/rex", "/usr/bin/rex",
} do
  if exists(p) then REX = p break end
end

-- Opens the worktree picker in a new tab of the session you're in.
-- The tab closes when you pick something, or stays to show a message.
rex.action{
  name = "worktrees",
  title = "Worktrees…",
  run = function(ctx, args)
    rex.exec{ REX, "run", "-s", ctx.session_id, "--label", "Worktrees",
              "-c", HOME, "--env", "REX_WT_PAUSE=1", "--", REX_WT, "pick" }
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
