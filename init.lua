-- Rex config, shared across machines (keep ~/.config/rex in git; see README.md).
-- rex-workspaces (https://github.com/babarot/rex-workspaces): a session per repo,
-- a tab per worktree, with its default layout (Claude Code beside a shell).
--   cmd+n        Pick a repo: go to its session, open one of its worktrees, or type a name for a new one
--   ctrl+cmd+n   New worktree of the repo you're in, in a tab of its own
-- Closing a worktree's tab removes the worktree once its work is all in git elsewhere.

-- The plugin ships with the CLI (brew install babarot/tap/rex-workspaces).
local lua = "/opt/homebrew/share/rex-workspaces/lua/"
package.path = lua .. "?.lua;" .. lua .. "?/init.lua;" .. package.path

local workspaces = require("rex-workspaces")
workspaces.setup{
  repos = [[find ~/code -maxdepth 3 -name .git -prune | sed 's|/\.git$||']],
  repo_home = "~/code/chrishoffman",
}
rex.bind("cmd+n", "workspaces_open_repo")
rex.bind("ctrl+cmd+n", "workspaces_open")
