#!/bin/bash

# Test script untuk CodeXA

set -e

echo "Running tests..."

# Run all tests with coverage
go test -v -race -coverprofile=coverage.out ./...

# Generate coverage report
go tool cover -html=coverage.out -o coverage.html

echo "Tests completed!"
echo "Coverage report: coverage.html"
