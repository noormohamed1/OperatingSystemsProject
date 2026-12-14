#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"; OUT="$ROOT/evidence/generated"; mkdir -p "$OUT"
run(){ n="$1"; shift; echo "===== $n =====" | tee "$OUT/$n.log"; "$@" 2>&1 | tee -a "$OUT/$n.log"; }
run setup_check bash "$ROOT/scripts/setup_check.sh"; run directory_management bash "$ROOT/scripts/01_directory_management.sh"; run search_text bash "$ROOT/scripts/02_search_text_processing.sh"; run permissions_user_info bash "$ROOT/scripts/03_permissions_user_info.sh"; run system_information bash "$ROOT/scripts/04_system_information.sh"; run backup_restore bash "$ROOT/scripts/05_backup_restore.sh"; run programs bash "$ROOT/evidence/run_programs.sh"; run git_workflow bash "$ROOT/git-workflow/demo_git_workflow.sh"; echo "Evidence generated in $OUT"
