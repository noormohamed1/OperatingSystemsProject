#!/usr/bin/env bash
set -Eeuo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; 
source "$D/common.sh"; safe_workspace; R="$EVIDENCE_DIR/system_information_report.txt"
{ echo 'System information report'; 
echo '========================='; 
printf 'whoami: '; whoami; printf 'hostname: '; hostname; 

printf 'working directory: '; pwd; printf 'date: '; date --iso-8601=seconds; printf 'kernel: '; uname -srmo; printf 'shell: %s\n' "${SHELL:-unknown}"; 
echo 'Memory:'; free -h 2>/dev/null || true; echo 'Disk:'; df -h "$PROJECT_ROOT";
 
echo 'Uptime:'; uptime 2>/dev/null || true; } | tee "$R"
printf 'Saved report to %s\n' "$R"
