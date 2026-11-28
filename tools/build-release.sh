#!/bin/sh
# Assembles the folder to upload to the Workshop. The uploader sends every file in the folder,
# so only the mod itself is copied. The output is replaced on every run.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/../_release/fast_unified_japan"
rm -rf "$out"
mkdir -p "$out"
cp -R "$root/.metadata" "$root/in_game" "$root/main_menu" "$out/"
find "$out" -name .DS_Store -delete
cd "$out" && find . -type f | sort
