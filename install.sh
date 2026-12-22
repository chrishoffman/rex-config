#!/usr/bin/env bash
# Sets up this Rex config on a new machine. Run from ~/.config/rex.
set -euo pipefail
command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }
brew list rex-workspaces >/dev/null 2>&1 || brew install babarot/tap/rex-workspaces

# rexdiff: the agent's diff in the worktree tab's top-right pane. Its tap has to be trusted.
if ! brew list --cask rexdiff >/dev/null 2>&1; then
  brew tap rednafi/rexdiff https://github.com/rednafi/rexdiff
  brew trust rednafi/rexdiff
  brew install --cask rexdiff
fi
# Writes rexdiff_toggle.lua (it holds this machine's rexdiff path); keeps rexdiff.lua.
rexdiff install

# Claude's SessionStart hook can rename the Rex session; rex-workspaces finds a repo's
# session by its name, so keep naming off inside its worktrees.
settings="$HOME/.claude/settings.json"
NEW='/bin/sh -c '\''case "$PWD" in "$HOME"/.rex/worktrees/*) n=false;; *) n=true;; esac; rex __internal session-start --agent claude --feature-session-naming=$n 2>/dev/null || true'\'''
if [[ -f $settings ]] && grep -q 'rex __internal session-start' "$settings"; then
  tmp=$(mktemp)
  jq --arg new "$NEW" 'walk(if type == "object" and (.command? // "" | tostring | contains("rex __internal session-start")) then .command = $new else . end)' "$settings" >"$tmp" && mv "$tmp" "$settings"
  echo "Updated the Rex SessionStart hook in $settings"
fi

mkdir -p ~/.claude/skills && ln -sfn "$(brew --prefix)/share/rex-workspaces/skills/rex-workspaces" ~/.claude/skills/rex-workspaces

rex config check >/dev/null && rex config reload >/dev/null && echo "Rex config loaded."
