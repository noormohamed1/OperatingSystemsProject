# Operating Systems Project

A safe, reproducible Ubuntu/Linux project covering Bash administration, automation, programming, and Git. It runs in Linux, WSL, Visual Studio Code, and Visual Studio with WSL/CMake support.

## Project details
- Course: Operating Systems
- Team member:         - Student ID: 
-  Nour Mohamed Ahmed  - `224101595`
- Nour Elsayed         -224101563
- Submission date: 2026-12-10

Replace only the marked identity fields before submission. Never store passwords, tokens, or private keys in this repository.

## Quick start
```bash
bash scripts/setup_check.sh
bash evidence/run_all.sh
```
All demonstrations write only below `runtime/demo_workspace` or `evidence/generated`. They use strict Bash mode, quoted paths, checked results, non-overwriting copies, and timestamped backups. They do not run sudo or alter host users and groups.

## Contents
- `scripts/01_directory_management.sh`: directories, files, copy, move, safe removal, absolute/relative paths.
- `scripts/02_search_text_processing.sh`: find, grep literal/pattern searches, sort, uniq, head, tail, line counts.
- `scripts/03_permissions_user_info.sh`: chmod, permission inspection, id, groups, getent.
- `scripts/04_system_information.sh`: whoami, hostname, pwd, date, kernel, memory, disk, uptime.
- `scripts/05_backup_restore.sh`: date-based tar backup, restore, verification.
- `scripts/06_project_menu.sh`: menu-driven wrapper with input, functions, loops, conditions, and arguments.
- `programs/`: Python, C, C++, Java, and Bash examples.
- `git-workflow/`: branch, merge, conflict, offline remote, GitHub connection instructions.
- `report/FINAL_REPORT.md`: rubric-mapped report.

## Build commands
```bash
python3 programs/python/hello.py
mkdir -p build
gcc programs/c/main.c -Wall -Wextra -std=c11 -o build/main_c && ./build/main_c
g++ programs/cpp/main.cpp -Wall -Wextra -std=c++17 -o build/main_cpp && ./build/main_cpp
mkdir -p build/java && javac -d build/java programs/java/Main.java && java -cp build/java Main
bash programs/bash/hello.sh Linux
```
C/C++ can also be opened with the included `CMakeLists.txt` and `CMakePresets.json`. Bash, Python, Java, and Git run from the Linux/WSL terminal.

## GitHub
Run `bash git-workflow/demo_git_workflow.sh` for a local, offline demonstration of status, add, commit, log, diff, branch, merge, conflict resolution, push, clone, and pull. For GitHub, create an empty repository, replace the placeholder in `git-workflow/github_commands.sh`, and authenticate with SSH or a credential manager. Do not put credentials in files.
