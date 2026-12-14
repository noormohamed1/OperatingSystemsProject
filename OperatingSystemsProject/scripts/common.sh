#!/usr/bin/env bash
set -Eeuo pipefail
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RUNTIME_DIR="$PROJECT_ROOT/runtime"
WORKSPACE="$RUNTIME_DIR/demo_workspace"
EVIDENCE_DIR="$PROJECT_ROOT/evidence/generated"
log(){ printf '[INFO] %s\n' "$*"; }
warn(){ printf '[WARN] %s\n' "$*" >&2; }
die(){ printf '[ERROR] %s\n' "$*" >&2; exit 1; }
safe_workspace(){ mkdir -p "$WORKSPACE" "$EVIDENCE_DIR";
case "$WORKSPACE" in "$PROJECT_ROOT"/*) :;; *) die 'Unsafe workspace';; esac; }
assert_inside_workspace(){ local p; p="$(realpath -m "$1")"; 
case "$p" in "$WORKSPACE"|"$WORKSPACE"/*) :;; *) die "Refusing unsafe path: $p";; esac; }
