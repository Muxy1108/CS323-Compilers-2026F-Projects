#!/usr/bin/env bash
# Run from the project root. Use a fresh directory to avoid stale binaries.
set -euo pipefail
: "${B04_DIR:?set B04_DIR to an empty absolute directory}"
: "${ANTLR_JAR:?set ANTLR_JAR to the absolute path of the complete jar}"
mkdir -p "$B04_DIR"
for key in E0 E1 F; do
    dir="$B04_DIR/$key"
    mkdir "$dir"
    case "$key" in
        E0) git archive ad5b25f | tar -x -C "$dir" ;;
        E1) git archive 1f1b747 | tar -x -C "$dir" ;;
        F) cp -r src runtime scripts examples testcases *.g4 Makefile "$dir/" ;;
    esac
    make -s -C "$dir" build
done
python3 -B benchmarks/b04/probe.py
