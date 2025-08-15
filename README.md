# CodeXA

Aplikasi Go yang mengikuti struktur direktori standar dan best practices.

## Struktur Direktori

```
codexa/
├── cmd/                    # Entry point aplikasi
│   └── codexa/            # Aplikasi utama
├── internal/              # Kode private (tidak bisa diimport dari luar)
│   ├── app/               # Kode aplikasi spesifik
│   └── pkg/               # Shared internal packages
├── pkg/                   # Library public (bisa diimport dari luar)
├── api/                   # API specifications (OpenAPI/gRPC)
├── web/                   # Web assets
├── configs/               # Configuration templates
├── scripts/               # Build dan utility scripts
├── build/                 # Packaging dan CI
├── deployments/           # Deploy configurations
├── docs/                  # Documentation
├── examples/              # Usage examples
└── test/                  # Test files dan data
```

## Cara Menjalankan

### Production

```bash
go run cmd/codexa/main.go
```

### Development (dengan Live Reload)

```bash
# Setup development environment (install air)
make setup-dev

# Jalankan dengan live reload
make dev
```

Atau menggunakan script:

```bash
# Linux/Mac
./scripts/dev.sh

# Windows PowerShell
./scripts/dev.ps1
```

## Build

```bash
# Build binary
make build
# atau
go build -o bin/codexa cmd/codexa/main.go
```

## Testing

```bash
make test
# atau
go test ./...
```
