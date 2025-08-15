# Multi-stage build untuk CodeXA
FROM golang:1.21-alpine AS builder

WORKDIR /app

# Install git (diperlukan untuk go modules)
RUN apk add --no-cache git

# Copy go mod files
COPY go.mod go.sum ./

# Download dependencies
RUN go mod download

# Copy source code
COPY . .

# Build aplikasi
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o bin/codexa cmd/codexa/main.go

# Final stage - minimal image
FROM alpine:latest

# Install ca-certificates for HTTPS requests
RUN apk --no-cache add ca-certificates

WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/bin/codexa .

# Create non-root user
RUN addgroup -S codexa && adduser -S codexa -G codexa
USER codexa

# Expose port
EXPOSE 8080

# Run aplikasi
CMD ["./codexa"]
