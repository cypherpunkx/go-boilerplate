#!/bin/bash

# Build script untuk CodeXA

set -e

echo "Building CodeXA..."

# Create bin directory if not exists
mkdir -p bin

# Build for current platform
go build -ldflags="-s -w" -o bin/codexa cmd/codexa/main.go

echo "Build completed successfully!"
echo "Binary location: bin/codexa"
