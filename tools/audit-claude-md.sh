#!/bin/sh
# Fails when CLAUDE.md exceeds the byte budget declared in it.
f="$(dirname "$0")/../CLAUDE.md"
budget=4096
size=$(wc -c < "$f" | tr -d ' ')
echo "CLAUDE.md: $size / $budget bytes"
[ "$size" -le "$budget" ]
