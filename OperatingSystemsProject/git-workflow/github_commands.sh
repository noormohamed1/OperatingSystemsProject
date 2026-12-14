#!/usr/bin/env bash
set -Eeuo pipefail
REMOTE_URL="git@github.com:REPLACE_WITH_GITHUB_USERNAME/operating-systems-project.git"
if [[ "$REMOTE_URL" == *REPLACE_WITH_GITHUB_USERNAME* ]]; then 
echo 'Set REMOTE_URL before connecting to GitHub.'; exit 0; fi
git remote add github "$REMOTE_URL" 2>/dev/null || git remote set-url github "$REMOTE_URL";
git push -u github main; 
git pull --ff-only github main;
git remote -v
