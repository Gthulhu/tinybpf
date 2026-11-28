// Command bootstrap traces process starts and exits, like bootstrap from libbpf-bootstrap.
package main

import (
	"context"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/kyleseneker/tinybpf/examples/bootstrap/internal/loader"
	"github.com/kyleseneker/tinybpf/examples/bootstrap/internal/reader"
)

func main() {
	var objectPath string
	var minDurationMs uint64
	flag.StringVar(&objectPath, "object", "build/bootstrap.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Uint64Var(&minDurationMs, "d", 0, "Minimum process duration (ms) to report; disables exec events.")
	flag.Parse()

	if err := run(objectPath, time.Duration(minDurationMs)*time.Millisecond); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run loads and attaches the programs and prints events until interrupted.
func run(objectPath string, minDuration time.Duration) error {
	loaded, err := loader.LoadAndAttach(objectPath, minDuration)
	if err != nil {
		return fmt.Errorf("failed to load/attach: %w", err)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	if err := reader.Run(ctx, loaded.RingBuf, os.Stdout); err != nil {
		return fmt.Errorf("reader error: %w", err)
	}
	return nil
}
