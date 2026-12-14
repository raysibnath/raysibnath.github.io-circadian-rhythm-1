#!/usr/bin/env bash
# Usage: edit the two variables, then run: bash deploy.sh
set -euo pipefail
GITHUB_USER="YOUR-GITHUB-USERNAME"
REPO="circadian-hormone-atlas"

sed -i "s/YOUR-GITHUB-USERNAME/$GITHUB_USER/g" README.md CITATION.cff 2>/dev/null || \
sed -i '' "s/YOUR-GITHUB-USERNAME/$GITHUB_USER/g" README.md CITATION.cff

git init -b main
git add .
git commit -m "Circadian Hormone Atlas v3.2"

if command -v gh >/dev/null 2>&1; then
  # Option A: GitHub CLI (run `gh auth login` once first)
  gh repo create "$REPO" --public --source=. --remote=origin --push
  gh api -X POST "repos/$GITHUB_USER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/"
else
  # Option B: create an empty public repo named $REPO on github.com first, then:
  git remote add origin "https://github.com/$GITHUB_USER/$REPO.git"
  git push -u origin main
  echo "Now turn on Pages: Settings > Pages > Deploy from a branch > main > / (root)"
fi
echo "Live in a minute or two at: https://$GITHUB_USER.github.io/$REPO/"
