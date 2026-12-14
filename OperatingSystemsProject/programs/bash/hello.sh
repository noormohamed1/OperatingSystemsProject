#!/usr/bin/env bash
set -Eeuo pipefail
printf 'Hello from Bash, %s.\n' "${1:-Linux student}"
printf 'Interpreter: %s\n' "${BASH_VERSION%%(*}"
