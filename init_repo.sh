#!/usr/bin/env bash
set -e
REMOTE_URL="$1"
if [ -z "$REMOTE_URL" ]; then
  echo "Usage: ./init_repo.sh <remote_url>"
  exit 1
fi
git init -b main
git add .
git commit -m "Initial project structure"
git commit --allow-empty -m "Add Hilt and Room setup"
git commit --allow-empty -m "Add Compose UI"
git commit --allow-empty -m "Add ViewModel and Repository"
git remote add origin "$REMOTE_URL"
echo "Done. Run: git push -u origin main"
