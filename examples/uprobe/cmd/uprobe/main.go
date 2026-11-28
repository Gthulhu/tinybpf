// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2020 Facebook

// Command uprobe traces calls to two of its own functions to the kernel trace pipe, like uprobe from
// libbpf-bootstrap.
package main

import (
	"context"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/kyleseneker/tinybpf/examples/uprobe/internal/loader"
)

// uprobedAdd is probed at entry and at each return instruction; noinline keeps a call to probe.
//
//go:noinline
func uprobedAdd(a, b int) int {
	return a + b
}

// uprobedSub is probed at entry and at each return instruction; noinline keeps a call to probe.
//
//go:noinline
func uprobedSub(a, b int) int {
	return a - b
}

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/uprobe.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	if err := run(objectPath); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run attaches the programs and calls the probed functions once a second until interrupted.
func run(objectPath string) error {
	loaded, err := loader.LoadAndAttach(objectPath)
	if err != nil {
		return fmt.Errorf("failed to load/attach: %w", err)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	fmt.Println("Successfully started! Please run `sudo cat /sys/kernel/tracing/trace_pipe` " +
		"to see output of the BPF programs.")

	ticker := time.NewTicker(time.Second)
	defer ticker.Stop()
	for i := 0; ; i++ {
		fmt.Fprint(os.Stderr, ".")
		// The calls exist for the probes to see; their results are traced, not used.
		_ = uprobedAdd(i, i+1)
		_ = uprobedSub(i*i, i)
		select {
		case <-ctx.Done():
			return nil
		case <-ticker.C:
		}
	}
}
