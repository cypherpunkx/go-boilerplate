# Makefile untuk CodeXA

.PHONY: build run test clean lint dev air-install

# Build aplikasi
build:
	go build -o bin/codexa cmd/codexa/main.go

# Jalankan aplikasi
run:
	go run cmd/codexa/main.go

# Development dengan live reload (memerlukan air)
dev:
	air

# Install air untuk development
air-install:
	go install github.com/cosmtrek/air@latest

# Jalankan tests
test:
	go test -v ./...

# Bersihkan build artifacts
clean:
	rm -rf bin/ tmp/
	go clean

# Lint kode
lint:
	golangci-lint run

# Install dependencies
deps:
	go mod download
	go mod tidy

# Format kode
fmt:
	go fmt ./...

# Setup development environment
setup-dev: deps air-install
	@echo "Development environment setup complete!"
	@echo "Run 'make dev' to start development with live reload"
