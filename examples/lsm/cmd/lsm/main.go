// Command lsm denies every bpf() system call while it runs, like lsm from libbpf-bootstrap.
package main

import (
	"context"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/kyleseneker/tinybpf/examples/lsm/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/lsm.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	loaded, err := loader.LoadAndAttach(objectPath)
	if err != nil {
		fmt.Fprintf(os.Stderr, "failed to load/attach: %v\n", err)
		os.Exit(1)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	fmt.Println("Successfully started! Please run `sudo cat /sys/kernel/tracing/trace_pipe` " +
		"to see output of the BPF programs.")
	fmt.Println("Every bpf() call fails until this command exits.")

	ticker := time.NewTicker(time.Second)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			fmt.Fprint(os.Stderr, ".")
		}
	}
}
