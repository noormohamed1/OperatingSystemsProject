#!/usr/bin/env bash
set -Eeuo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; 
source "$D/common.sh"; safe_workspace
T="$WORKSPACE/permissions_demo"; 

mkdir -p "$T"; F="$T/permissions.txt"; 

printf 'permission demo\n' > "$F"
printf 'Initial: '; 
stat -c 'mode=%A numeric=%a owner=%U group=%G file=%n' "$F"; 

chmod 640 "$F"; printf 'After chmod 640: '; 

stat -c 'mode=%A numeric=%a owner=%U group=%G file=%n' "$F"
printf 'Current identity:\n'; id; 
printf 'Groups:\n'; groups; 
printf 'Primary group lookup:\n'; 

getent group "$(id -gn)" || true
printf 'Owner/group/others each have read=4, write=2, execute=1; chmod 640 means owner rw, group r, others none.\n'
printf 'No useradd/usermod/groupdel command is run on the host.\nPermissions and user information completed successfully.\n'
