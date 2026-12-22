-- Rex config, shared across machines (keep ~/.config/rex in git; see README.md).
-- rex-workspaces (https://github.com/babarot/rex-workspaces): a session per repo,
-- a tab per worktree, laid out as in its demo: Claude Code top left, rexdiff top
-- right, a shell across the bottom.
--   cmd+n        Pick a repo: go to its session, open one of its worktrees, or type a name for a new one
--   ctrl+cmd+n   New worktree of the repo you're in, in a tab of its own
-- Closing a worktree's tab removes the worktree once its work is all in git elsewhere.

-- The plugin ships with the CLI (brew install babarot/tap/rex-workspaces).
local lua = "/opt/homebrew/share/rex-workspaces/lua/"
package.path = lua .. "?.lua;" .. lua .. "?/init.lua;" .. package.path

-- rexdiff (rednafi/rexdiff): the agent's diff, with comments sent back to it.
-- It shows up in each new worktree tab; until it's installed, that pane is a shell.
local REVIEW = [[command -v rexdiff >/dev/null && rexdiff --agent agent; exec "${SHELL:-/bin/zsh}" -l]]

local workspaces = require("rex-workspaces")
workspaces.setup{
  repos = [[find ~/code -maxdepth 3 -name .git -prune | sed 's|/\.git$||']],
  repo_home = "~/code/chrishoffman",
  layout = function(wt)
    -- Claude, labeled agent and started on vars.prompt when given (for the skill).
    local agent = { "sh", "-c", [[claude "$@"; exec "${SHELL:-/bin/zsh}" -l]], "sh" }
    local prompt = wt.vars and wt.vars.prompt
    if type(prompt) == "string" and prompt ~= "" then
      agent[#agent + 1] = "--"
      agent[#agent + 1] = prompt
    end
    return rex.layout.vertical(0.67,
      rex.layout.horizontal(0.5, workspaces.pane(wt, agent, { label = "agent" }), workspaces.pane(wt, REVIEW)),
      workspaces.pane(wt))
  end,
}
rex.bind("cmd+n", "workspaces_open_repo")
rex.bind("ctrl+cmd+n", "workspaces_open")
require("rexdiff")
