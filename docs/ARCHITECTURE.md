# Arsitektur CodeXA

## Overview

CodeXA mengikuti struktur direktori Go yang standar dan best practices untuk memudahkan maintenance, testing, dan pengembangan.

## Struktur Direktori

### `/cmd`

Entry point untuk aplikasi executable. Setiap subdirektori merepresentasikan satu aplikasi yang bisa dijalankan.

- `cmd/codexa/` - Aplikasi utama CodeXA
- Berisi hanya kode minimal untuk bootstrapping
- Import logika dari `internal/` atau `pkg/`

### `/internal`

Kode private yang hanya bisa diakses oleh aplikasi dalam repository ini.

- `internal/app/` - Kode spesifik aplikasi
- `internal/pkg/` - Shared libraries internal

### `/pkg`

Library public yang bisa diimport oleh aplikasi lain.

- Hanya berisi kode yang matang dan stabil
- API harus terdokumentasi dengan baik

### `/api`

Definisi API dan kontrak:

- OpenAPI/Swagger specifications
- Protocol Buffer files
- JSON Schema

### Direktori Pendukung

- `/build` - Packaging dan CI configurations
- `/deployments` - Deploy templates (Docker, K8s, etc.)
- `/configs` - Configuration templates
- `/scripts` - Build dan utility scripts
- `/docs` - Documentation
- `/examples` - Usage examples
- `/test` - Test files dan test data

## Principles

1. **Separation of Concerns**: Pisahkan executable dari library
2. **Visibility Control**: Gunakan `internal/` untuk private code
3. **Reusability**: Hanya taruh code matang di `pkg/`
4. **Minimal Main**: Aplikasi main hanya berisi wiring logic

## Development Workflow

### Live Reload dengan Air

Project ini menggunakan [Air](https://github.com/cosmtrek/air) untuk live reload selama development:

- **Konfigurasi**: `.air.toml` - dikonfigurasi optimal untuk struktur project ini
- **Watched Files**: Semua `.go`, `.yml`, `.yaml`, `.json` files
- **Excluded**: `vendor/`, `build/`, `test/testdata/`, dll.
- **Build Target**: `cmd/codexa/main.go` → `tmp/main`
- **Auto Restart**: Aplikasi restart otomatis saat ada perubahan

### Commands

```bash
# Setup development environment
make setup-dev

# Start development dengan live reload
make dev

# Build production
make build
```
