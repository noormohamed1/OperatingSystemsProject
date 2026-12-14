#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"; DEMO="$ROOT/runtime/git_demo"; python3 - "$DEMO" <<'PY'
import sys, shutil
from pathlib import Path
p=Path(sys.argv[1])
if p.exists(): shutil.rmtree(p)
PY
mkdir -p "$DEMO/clone"; cd "$DEMO"; mkdir source; cd source
git init -q -b main; git config user.name 'Operating Systems Student'; git config user.email 'student@example.invalid'
echo '# Git workflow demo' > notes.md; git add notes.md; git commit -q -m 'chore: initialize Git workflow demo'
echo 'working directory -> staging area -> commit history' >> notes.md; git status --short; git diff; git add notes.md; git commit -q -m 'docs: explain Git areas'; git --no-pager log --oneline --decorate -3
git switch -q -c feature/commands; echo 'Feature branch line' > feature.txt; git add feature.txt; git commit -q -m 'feat: add feature branch note'; git switch -q main; echo 'Main branch line' >> notes.md; git add notes.md; git commit -q -m 'docs: add main branch note'; git merge --no-edit feature/commands >/dev/null
git switch -q -c conflict-a; sed -i 's/^Main branch line$/Resolved line from conflict-a/' notes.md; git add notes.md; git commit -q -m 'change: conflict-a wording'; git switch -q main; git switch -q -c conflict-b; sed -i 's/^Main branch line$/Resolved line from conflict-b/' notes.md; git add notes.md; git commit -q -m 'change: conflict-b wording'; git switch -q main
git merge --no-edit conflict-b >/dev/null; set +e; git merge conflict-a >/dev/null 2>&1; s=$?; set -e; ((s!=0)) || { echo 'Expected conflict did not occur'; exit 1; }; echo 'Conflict detected as expected:'; git status --short; printf 'Resolved line after conflict resolution\n' > notes.md; git add notes.md; git commit -q -m 'merge: resolve conflicting wording'; git --no-pager log --oneline --decorate --all -8
git init --bare -q "$DEMO/remote.git"; git remote add origin "$DEMO/remote.git"; git push -q -u origin main; git --git-dir="$DEMO/remote.git" symbolic-ref HEAD refs/heads/main; git clone -q "$DEMO/remote.git" "$DEMO/clone/checkout"; cd "$DEMO/clone/checkout"; git config user.name Clone; git config user.email clone@example.invalid; echo 'Clone verification line' >> notes.md; git add notes.md; git commit -q -m 'test: verify clone and pull workflow'; git push -q origin main; cd "$DEMO/source"; git pull -q --ff-only origin main; echo 'push: success'; echo 'clone: success'; echo 'pull: success'; echo 'Git workflow demonstration completed successfully.'
