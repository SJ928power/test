#!/bin/bash
# Build script for Dictionary project

set -e

echo "=== Dictionary Project Build Script ==="
echo ""

# Check if build directory exists, create if not
BUILD_DIR="build"
if [ ! -d "$BUILD_DIR" ]; then
    mkdir -p "$BUILD_DIR"
    echo "Created build directory: $BUILD_DIR"
fi

# Build all targets
echo "Configuring CMake..."
cmake -S all -B "$BUILD_DIR"

echo ""
echo "Building project..."
cmake --build "$BUILD_DIR" --config Release

echo ""
echo "=== Build completed successfully! ==="
echo ""
echo "Run tests:"
echo "  cd $BUILD_DIR && ctest --output-on-failure"
echo ""
echo "Run standalone example:"
echo "  ./$BUILD_DIR/standalone/Dictionary --example"
echo ""


