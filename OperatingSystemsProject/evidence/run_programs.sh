#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"; B="$ROOT/build"; mkdir -p "$B/java"
printf '$ python3 programs/python/hello.py\n'; python3 "$ROOT/programs/python/hello.py"
printf '$ gcc programs/c/main.c -Wall -Wextra -std=c11 -o build/main_c && ./build/main_c\n'; gcc "$ROOT/programs/c/main.c" -Wall -Wextra -std=c11 -o "$B/main_c"; "$B/main_c"
printf '$ g++ programs/cpp/main.cpp -Wall -Wextra -std=c++17 -o build/main_cpp && ./build/main_cpp\n'; g++ "$ROOT/programs/cpp/main.cpp" -Wall -Wextra -std=c++17 -o "$B/main_cpp"; "$B/main_cpp"
printf '$ javac -d build/java programs/java/Main.java && java -cp build/java Main\n'; javac -d "$B/java" "$ROOT/programs/java/Main.java"; java -cp "$B/java" Main
printf '$ bash programs/bash/hello.sh\n'; bash "$ROOT/programs/bash/hello.sh"; echo 'All five programs executed successfully.'
