#!/bin/bash

# Exit on error, undefined variables, and pipe failures
set -euo pipefail

# Default values
ARCH="${1:-linux-x64}"
CONFIG="${2:-Debug}"

# Build the paths
BUILD_DIR="./build/${ARCH}-${CONFIG}"
TEST_EXE="${BUILD_DIR}/bin/MyUnitTests"

# Function to display usage
show_usage() {
    echo "Usage: $0 [ARCH] [CONFIG] [TEST_ARGS...]"
    echo "  ARCH: Target architecture (default: linux-x64)"
    echo "  CONFIG: Build configuration (default: Debug)"
    echo "  TEST_ARGS: Additional arguments to pass to the test executable"
    echo ""
    echo "Examples:"
    echo "  $0                    # Use defaults (linux-x64 Debug)"
    echo "  $0 linux-x64 Release # Use linux-x64 Release"
    echo "  $0 linux-x64 Debug --verbose # Pass --verbose to test executable"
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

# Check if test executable exists
if [ ! -f "$TEST_EXE" ]; then
    echo "Error: Test executable not found at '$TEST_EXE'." >&2
    echo "Please ensure the project has been built successfully with tests enabled." >&2
    exit 1
fi

# Check if the test executable is actually executable
if [ ! -x "$TEST_EXE" ]; then
    echo "Error: File '$TEST_EXE' is not executable." >&2
    exit 1
fi

# Run the tests
echo "Running unit tests: $TEST_EXE"
echo "Build: $ARCH-$CONFIG"
echo "----------------------------------------"

# Shift the first two arguments (ARCH and CONFIG) and pass the rest to the test executable
shift 2 2>/dev/null || true
"$TEST_EXE" "$@"
