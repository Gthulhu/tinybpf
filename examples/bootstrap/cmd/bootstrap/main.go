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

	loaded, err := loader.LoadAndAttach(objectPath, time.Duration(minDurationMs)*time.Millisecond)
	if err != nil {
		fmt.Fprintf(os.Stderr, "failed to load/attach: %v\n", err)
		os.Exit(1)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	if err := reader.Run(ctx, loaded.RingBuf, os.Stdout); err != nil {
		fmt.Fprintf(os.Stderr, "reader error: %v\n", err)
		os.Exit(1)
	}
}
