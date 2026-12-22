#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-oss-issue-sniper}"

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI (gh) not found. Install it with: brew install gh"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "Logging into GitHub..."
  gh auth login
fi

git init -b main
git add .
git diff --cached --quiet || git commit -m "Initial commit: OSS Issue Sniper"

OWNER="$(gh api user -q .login)"
if gh repo view "$OWNER/$REPO_NAME" >/dev/null 2>&1; then
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$OWNER/$REPO_NAME.git"
  git push -u origin main
else
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
fi

gh api -X POST "repos/$OWNER/$REPO_NAME/pages" -f build_type=workflow >/dev/null 2>&1 || true

echo ""
echo "Deployed! Your live site will be ready in ~30 seconds at:"
echo "https://$OWNER.github.io/$REPO_NAME/"
