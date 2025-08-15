// Package main adalah entry point utama untuk aplikasi codexa
package main

import (
	"log"
	"os"

	"codexa/internal/app/codexa"
)

func main() {
	// Main function minimal - hanya melakukan wiring dan memanggil logika dari internal
	if err := codexa.Run(os.Args, os.Environ()); err != nil {
		log.Fatal(err)
	}
}
