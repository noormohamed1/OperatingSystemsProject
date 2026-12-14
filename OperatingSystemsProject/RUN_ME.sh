#!/bin/bash
cd "$(dirname "$0")" || exit 1
echo "======================================"
echo " Operating Systems Project - running"
echo "======================================"
echo
bash evidence/run_all.sh
echo
echo "Done. Everything is saved in evidence/generated"
echo
read -r -p "Press Enter to close..." _
