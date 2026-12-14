#!/usr/bin/env bash
set -Eeuo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; 
source "$D/common.sh"; safe_workspace
T="$WORKSPACE/text_demo";

 mkdir -p "$T/docs" "$T/logs"
printf 'INFO startup\nERROR disk check failed\nINFO retry\n' > "$T/logs/app.log";
printf 'Linux shell scripting\nPython terminal program\nLinux permissions\n' > "$T/docs/notes.txt"; 
printf 'C compiler\nC++ compiler\nJava runtime\n' > "$T/docs/toolchain.md"
printf 'TXT files:\n'; 

find "$T" -type f -name '*.txt' -print | sort
printf 'Literal Linux:\n'; 

grep -RFn -- Linux "$T"; printf 'ERROR/WARN pattern:\n'; 
grep -REn -- 'ERROR|WARN' "$T" || true

printf 'Unique extensions:\n'; 
find "$T" -type f -printf '%f\n' | awk -F. 'NF>1{print $NF}' | sort | uniq
printf 'First and last notes lines:\n'; head -n1 "$T/docs/notes.txt"; 

tail -n1 "$T/docs/notes.txt"
printf 'ERROR line count: ';

 grep -R 'ERROR' "$T" | wc -l;
printf 'Search/text processing completed successfully.\n'
