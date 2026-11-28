#!/usr/bin/env bash
# Build if needed, then run from the repo root so the data/ paths resolve.
set -euo pipefail
cd "$(dirname "$0")/.."
if [ ! -x academic_system ]; then
  g++ -std=c++17 -Wall -Iinclude src/*.cpp -o academic_system
fi
if [ ! -f data/database.txt ]; then
  cp data/sample/sample_database.txt data/database.txt
  echo "No data/database.txt found, started from data/sample/sample_database.txt"
fi
./academic_system
