#!/usr/bin/env bash
# Build the console app from source. Output: ./academic_system in the repo root.
set -euo pipefail
cd "$(dirname "$0")/.."
g++ -std=c++17 -Wall -Iinclude src/*.cpp -o academic_system
echo "Built ./academic_system"
