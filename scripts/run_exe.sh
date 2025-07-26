#!/bin/bash

exePath=$(cat "./build/exe_path.txt" 2>/dev/null)

if [ -n "$exePath" ] && [ -f "$exePath" ]; then
  "$exePath" 2>&1
elif [ -n "$exePath" ]; then
  echo "Error: Invalid path: $exePath" >&2
else
  echo "Warning: exe_path.txt not found." >&2
fi