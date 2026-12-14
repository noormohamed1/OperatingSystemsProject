#!/usr/bin/env bash
set -Eeuo pipefail
missing=0; for c in bash git python3 gcc g++ javac java tar find grep sort uniq head tail; do if command -v "$c" >/dev/null; then printf 'OK      %-8s %s\n' "$c" "$(command -v "$c")"; else printf 'MISSING %-8s\n' "$c"; missing=1; fi; done; ((missing==0)) || exit 1; echo 'All required tools are available.'
