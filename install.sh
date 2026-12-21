#!/usr/bin/env bash
# Set up this Rex config on a new machine:
#   git clone https://github.com/chrishoffman/rex-config ~/.config/rex && ~/.config/rex/install.sh
set -euo pipefail
DIR=$(cd "$(dirname "$0")" && pwd)

missing=()
for t in rex git jq fzf claude fresh lazygit gh; do command -v "$t" >/dev/null || missing+=("$t"); done
if ((${#missing[@]})); then
  echo "Missing: ${missing[*]}"
  if command -v brew >/dev/null; then
    pkgs=(); for t in "${missing[@]}"; do case $t in
      rex) echo "  rex: install the Rex app from superlogical.com" ;;
      claude) pkgs+=(--cask claude-code) ;;
      fresh) pkgs+=(fresh-editor) ;;
      *) pkgs+=("$t") ;;
    esac; done
    ((${#pkgs[@]})) && echo "  try: brew install ${pkgs[*]}"
  fi
fi

mkdir -p "$HOME/.local/bin"
ln -sf "$DIR/bin/rex-wt" "$HOME/.local/bin/rex-wt"
echo "Linked rex-wt into ~/.local/bin (make sure it's on your PATH)."
[[ -f $DIR/rex-wt.local.conf ]] || cp "$DIR/rex-wt.local.conf.example" "$DIR/rex-wt.local.conf"
command -v rex >/dev/null && rex config check | grep -E 'warning|error' || true
command -v rex >/dev/null && rex config reload >/dev/null && echo "Rex config reloaded."
echo "In Rex: Settings > General > Remote Control on, so tabs switch and side panes get smaller text."
