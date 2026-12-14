#!/usr/bin/env bash
set -Eeuo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; 
source "$D/common.sh"; safe_workspace
S="$WORKSPACE/backup_source"; B="$RUNTIME_DIR/backups"; R="$WORKSPACE/restore_result";

mkdir -p "$S/data" "$B" "$R"
printf 'Backup source created at %s\nSecond line\n' "$(date --iso-8601=seconds)" > "$S/data/important.txt"; printf 'Included file\n' > "$S/data/readme.txt"
A="$B/backup_$(date +%Y%m%d_%H%M%S).tar.gz"; tar -czf "$A" -C "$S" .; 
printf 'Created: %s\n' "$A"; 

rm -- "$S/data/important.txt"; tar -xzf "$A" -C "$R"
[[ -f "$R/data/important.txt" ]] && grep -q 'Backup source' "$R/data/important.txt" && echo 'RESTORE_STATUS=SUCCESS' || { echo 'RESTORE_STATUS=FAILURE' >&2; exit 1; }
printf 'Backup and restore completed successfully.\n'
