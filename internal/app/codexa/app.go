// Package codexa berisi logika aplikasi utama
package codexa

import (
	"context"
	"fmt"
	"log"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"
)

// Run menjalankan aplikasi dengan arguments dan environment variables yang diberikan
func Run(args []string, env []string) error {
	fmt.Println("🚀 Aplikasi codexa sedang berjalan...")

	// Setup HTTP server
	mux := http.NewServeMux()

	// Health check endpoint
	mux.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusOK)
		fmt.Fprintf(w, `{"status": "OK", "timestamp": "%s"}`, time.Now().Format(time.RFC3339))
	})

	// Ping endpoint
	mux.HandleFunc("/api/v1/ping", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusOK)
		fmt.Fprintf(w, `{"message": "pong", "timestamp": "%s"}`, time.Now().Format(time.RFC3339))
	})

	// Root endpoint
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusOK)
		fmt.Fprintf(w, `{"app": "codexa", "version": "1.0.0", "status": "running", "message": "Selamat datang di CodeXA! 🎉"}`)
	})

	// Server configuration
	server := &http.Server{
		Addr:         ":8081",
		Handler:      mux,
		ReadTimeout:  15 * time.Second,
		WriteTimeout: 15 * time.Second,
		IdleTimeout:  60 * time.Second,
	}

	// Start server dalam goroutine
	go func() {
		fmt.Printf("🌐 Server berjalan di http://localhost%s\n", server.Addr)
		fmt.Println("📄 Endpoints yang tersedia:")
		fmt.Println("   - GET / (info aplikasi)")
		fmt.Println("   - GET /health (health check)")
		fmt.Println("   - GET /api/v1/ping (ping test)")
		fmt.Println("⚡ Press Ctrl+C untuk stop")

		if err := server.ListenAndServe(); err != nil && err != http.ErrServerClosed {
			log.Fatalf("❌ Server error: %v", err)
		}
	}()

	// Menunggu signal untuk graceful shutdown
	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, syscall.SIGTERM)
	<-quit

	fmt.Println("\n🛑 Shutting down server...")

	// Graceful shutdown dengan timeout 30 detik
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()

	if err := server.Shutdown(ctx); err != nil {
		return fmt.Errorf("server forced to shutdown: %w", err)
	}

	fmt.Println("✅ Server stopped gracefully")
	return nil
}
