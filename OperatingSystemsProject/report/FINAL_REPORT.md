# Operating Systems project report

## Identity
Course: Operating Systems.
Student: Nour Mohamed Ahmed. student ID: 224101595
Student: Nour Elsayed.       Student ID: `224101563`.
Submission date: 2026-12-10.

## Implementation
The six scripts in `scripts/` cover directory/file management, searching and text processing, permissions and user information, system information, backup/restore, and a menu-driven task. They use strict mode, quoted paths, checked results, non-overwriting copies, timestamped archives, and a workspace below `runtime/demo_workspace`. No host users, groups, or system files are changed.

`evidence/run_programs.sh` runs Python, C, C++, Java, and Bash. Python and Bash use interpreters. C and C++ are compiled with GCC/G++. Java is compiled with `javac` and executed by the JVM. `CMakeLists.txt` supports C/C++ builds in Linux and Visual Studio/VS Code CMake workflows.

`git-workflow/demo_git_workflow.sh` demonstrates configuration, status, staging, commits, log, diff, branch creation, merge, a deliberate conflict, resolution, and offline push/clone/pull against a local bare remote. `git-workflow/github_commands.sh` connects the local repository to a real GitHub repository after the owner supplies the URL and authenticated SSH or credential-manager setup.

## Evidence
Run `bash scripts/setup_check.sh` and `bash evidence/run_all.sh`. Logs are written to `evidence/generated/`. Regenerate them on the final Linux machine so the hostname, timestamps, tool versions, and account name match the presentation environment.

## Visual Studio and Linux
On Linux, open the folder in Visual Studio Code and use the integrated terminal. In Visual Studio on Windows, open the project through WSL and use CMake for the C/C++ targets. Bash, Python, Java, and Git demonstrations run in the Linux/WSL terminal.

## Finalization
Replace the student ID, additional member fields, and GitHub placeholder before submission. Do not include credentials in the archive.
