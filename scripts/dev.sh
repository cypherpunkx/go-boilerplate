#!/bin/bash

# Development script untuk CodeXA dengan Air live reload

set -e

echo "🚀 Starting CodeXA Development Environment..."

# Check if air is installed
if ! command -v air &> /dev/null; then
    echo "❌ Air tidak ditemukan. Installing air..."
    go install github.com/cosmtrek/air@latest
    echo "✅ Air berhasil diinstall!"
fi

# Check if air config exists
if [ ! -f ".air.toml" ]; then
    echo "❌ .air.toml tidak ditemukan!"
    exit 1
fi

# Create tmp directory if not exists
mkdir -p tmp

echo "👀 Watching files untuk auto-reload..."
echo "📝 Edit file Go apapun dan aplikasi akan otomatis restart"
echo "⚡ Tekan Ctrl+C untuk stop"
echo ""

# Start air
air
