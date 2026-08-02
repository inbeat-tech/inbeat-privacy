#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! gh auth status >/dev/null 2>&1; then
  echo "Run: gh auth login -h github.com -p ssh -w"
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  gh repo create SFantasy/inbeat-privacy \
    --public \
    --description "InBeat privacy policy and terms (GitHub Pages)" \
    --source=. \
    --remote=origin \
    --push
else
  git push -u origin HEAD
fi

# Enable GitHub Pages from main branch root
gh api -X POST "repos/SFantasy/inbeat-privacy/pages" \
  -f build_type=legacy \
  -f source[branch]=main \
  -f source[path]=/ \
  2>/dev/null || \
gh api -X PUT "repos/SFantasy/inbeat-privacy/pages" \
  -f build_type=legacy \
  -f source[branch]=main \
  -f source[path]=/ \
  2>/dev/null || \
echo "If Pages API failed, enable manually: Settings → Pages → Deploy from branch → main / (root)"

echo
echo "Privacy Policy URL:"
echo "https://sfantasy.github.io/inbeat-privacy/"
