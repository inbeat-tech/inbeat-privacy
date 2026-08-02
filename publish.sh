#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

REPO="inbeat-tech/inbeat-privacy"
PAGES_URL="https://inbeat-tech.github.io/inbeat-privacy/"
REMOTE_URL="git@github.com:${REPO}.git"

# Resolve gh even when ~/.local/bin is not on PATH (common on this machine).
if command -v gh >/dev/null 2>&1; then
  GH="$(command -v gh)"
elif [[ -x "$HOME/.local/bin/gh" ]]; then
  GH="$HOME/.local/bin/gh"
else
  GH=""
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE_URL"
else
  git remote add origin "$REMOTE_URL"
fi

git push -u origin HEAD

if [[ -n "$GH" ]] && "$GH" auth status >/dev/null 2>&1; then
  "$GH" api -X POST "repos/${REPO}/pages" \
    -f build_type=legacy \
    -f source[branch]=main \
    -f source[path]=/ \
    2>/dev/null || \
  "$GH" api -X PUT "repos/${REPO}/pages" \
    -f build_type=legacy \
    -f source[branch]=main \
    -f source[path]=/ \
    2>/dev/null || \
  echo "If Pages API failed, enable manually: Settings → Pages → Deploy from branch → main / (root)"
else
  echo "Enable Pages manually (or after gh auth): Settings → Pages → Deploy from branch → main / (root)"
fi

echo
echo "Privacy Policy URL:"
echo "$PAGES_URL"
