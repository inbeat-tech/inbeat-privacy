#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Resolve gh even when ~/.local/bin is not on PATH (common on this machine).
if command -v gh >/dev/null 2>&1; then
  GH="$(command -v gh)"
elif [[ -x "$HOME/.local/bin/gh" ]]; then
  GH="$HOME/.local/bin/gh"
else
  echo "gh not found. Install GitHub CLI, or create the repo in the browser and run:"
  echo "  git remote add origin git@github.com:SFantasy/inbeat-privacy.git"
  echo "  git push -u origin main"
  exit 1
fi

if ! "$GH" auth status >/dev/null 2>&1; then
  echo "GitHub CLI is not logged in. Run:"
  echo "  $GH auth login -h github.com -p ssh -w"
  echo "Then re-run: ./publish.sh"
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  "$GH" repo create SFantasy/inbeat-privacy \
    --public \
    --description "InBeat privacy policy and terms (GitHub Pages)" \
    --source=. \
    --remote=origin \
    --push
else
  git push -u origin HEAD
fi

# Enable GitHub Pages from main branch root
"$GH" api -X POST "repos/SFantasy/inbeat-privacy/pages" \
  -f build_type=legacy \
  -f source[branch]=main \
  -f source[path]=/ \
  2>/dev/null || \
"$GH" api -X PUT "repos/SFantasy/inbeat-privacy/pages" \
  -f build_type=legacy \
  -f source[branch]=main \
  -f source[path]=/ \
  2>/dev/null || \
echo "If Pages API failed, enable manually: Settings → Pages → Deploy from branch → main / (root)"

echo
echo "Privacy Policy URL:"
echo "https://sfantasy.github.io/inbeat-privacy/"
