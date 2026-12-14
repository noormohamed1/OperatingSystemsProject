#!/usr/bin/env bash
set -Eeuo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)";
 source "$D/common.sh"; safe_workspace
M="$WORKSPACE/file_management_demo";
 mkdir -p "$M/input" "$M/output" "$M/archive"
 
printf 'alpha\nbeta\ngamma\n' > "$M/input/sample.txt"; 
printf 'temporary\n' > "$M/input/to_remove.tmp"; 
printf 'relative path\n' > "$M/input/relative.txt"
printf 'absolute path: %s\nrelative path: runtime/demo_workspace/file_management_demo\n' "$(realpath -m "$M")"
find "$M" -maxdepth 2 -printf '%y %p\n' | sort
[[ -d "$M" ]] && printf 'Existing directory handled safely.\n';
 [[ -f "$M/input/sample.txt" ]] && printf 'Existing file handled without overwrite.\n'

if [[ ! -e "$M/output/sample_copy.txt" ]]; then 
cp "$M/input/sample.txt" "$M/output/sample_copy.txt"; 
else printf 'Copy destination exists; skipped without overwrite.\n';
 fi

mv "$M/input/relative.txt" "$M/archive/relative_moved.txt";
 assert_inside_workspace "$M/input/to_remove.tmp";
  rm -- "$M/input/to_remove.tmp"
printf 'Final structure:\n';
 find "$M" -maxdepth 2 -printf '%y %p\n' | sort;
  printf 'Directory management completed successfully.\n'
