#!/bin/bash

# Exit on error, undefined variables, and pipe failures
set -euo pipefail

# Default values
ARCH="${1:-linux-x64}"
CONFIG="${2:-Debug}"

# Build the paths
BUILD_DIR="./build/${ARCH}-${CONFIG}"
EXE_PATH_FILE="${BUILD_DIR}/exe_path.txt"

# Function to display usage
show_usage() {
    echo "Usage: $0 [ARCH] [CONFIG]"
    echo "  ARCH: Target architecture (default: linux-x64)"
    echo "  CONFIG: Build configuration (default: Debug)"
    echo ""
    echo "Examples:"
    echo "  $0                    # Use defaults (linux-x64 Debug)"
    echo "  $0 linux-x64 Release # Use linux-x64 Release"
}

# Check if help was requested
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    show_usage
    exit 0
fi

# Validate build directory exists
if [ ! -d "$BUILD_DIR" ]; then
    echo "Error: Build directory '$BUILD_DIR' does not exist." >&2
    echo "Please run 'just build $ARCH $CONFIG' first." >&2
    exit 1
fi

# Check if exe_path.txt exists and read it
if [ ! -f "$EXE_PATH_FILE" ]; then
    echo "Error: exe_path.txt not found at '$EXE_PATH_FILE'." >&2
    echo "Please ensure the project has been built successfully." >&2
    exit 1
fi

# Read the executable path
exePath=$(cat "$EXE_PATH_FILE" 2>/dev/null | tr -d '\n\r')

# Validate the executable path
if [ -z "$exePath" ]; then
    echo "Error: exe_path.txt is empty." >&2
    exit 1
fi

# Check if the executable exists and is executable
if [ ! -f "$exePath" ]; then
    echo "Error: Executable not found at '$exePath'." >&2
    exit 1
fi

if [ ! -x "$exePath" ]; then
    echo "Error: File '$exePath' is not executable." >&2
    exit 1
fi

# Run the executable
echo "Running: $exePath"
echo "Build: $ARCH-$CONFIG"
echo "----------------------------------------"
"$exePath" "$@"