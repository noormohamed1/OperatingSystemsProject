#!/usr/bin/env bash
set -Eeuo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; 
source "$D/common.sh"

run(){ case "$1" in directories) bash "$D/01_directory_management.sh";; search) bash "$D/02_search_text_processing.sh";; permissions) bash "$D/03_permissions_user_info.sh";; system) bash "$D/04_system_information.sh";; backup) bash "$D/05_backup_restore.sh";; programs) bash "$PROJECT_ROOT/evidence/run_programs.sh";; *) warn "Unknown task: $1"; return 2;; esac; }

if [[ $# -gt 0 ]]; then
 [[ "$1" == all ]] && for x in directories search permissions system backup programs; do run "$x"; done || run "$1"; exit $?; fi
while true; 
do printf '\n1) directories 2) search 3) permissions 4) system 5) backup 6) programs 7) exit\nChoose: '; 
read -r c;
 case "$c" in 1)run directories;;2)run search;;3)run permissions;;4)run system;;5)run backup;;6)run programs;;7)exit 0;;*)warn 'Choose 1-7';;esac; done
