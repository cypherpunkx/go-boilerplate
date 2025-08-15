# Development script untuk CodeXA dengan Air live reload (PowerShell)

Write-Host "🚀 Starting CodeXA Development Environment..." -ForegroundColor Green

# Check if air is installed
try {
    air --version | Out-Null
    Write-Host "✅ Air sudah terinstall" -ForegroundColor Green
} catch {
    Write-Host "❌ Air tidak ditemukan. Installing air..." -ForegroundColor Yellow
    go install github.com/cosmtrek/air@latest
    Write-Host "✅ Air berhasil diinstall!" -ForegroundColor Green
}

# Check if air config exists
if (!(Test-Path ".air.toml")) {
    Write-Host "❌ .air.toml tidak ditemukan!" -ForegroundColor Red
    exit 1
}

# Create tmp directory if not exists
if (!(Test-Path "tmp")) {
    New-Item -ItemType Directory -Path "tmp" -Force | Out-Null
}

Write-Host "👀 Watching files untuk auto-reload..." -ForegroundColor Cyan
Write-Host "📝 Edit file Go apapun dan aplikasi akan otomatis restart" -ForegroundColor Cyan
Write-Host "⚡ Tekan Ctrl+C untuk stop" -ForegroundColor Cyan
Write-Host ""

# Start air
air
