// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2022 Hengqi Chen

// Command tc attaches a TC ingress program to the loopback interface that prints each IPv4 packet to the kernel
// trace pipe, like tc from libbpf-bootstrap.
package main

import (
	"context"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/kyleseneker/tinybpf/examples/tc/internal/loader"
)

// loIfindex is the loopback interface's index.
const loIfindex = 1

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/tc.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	if err := run(objectPath); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run attaches the program and waits until interrupted, then detaches it.
func run(objectPath string) error {
	loaded, err := loader.LoadAndAttach(objectPath, loIfindex)
	if err != nil {
		return fmt.Errorf("failed to load/attach: %w", err)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	fmt.Println("Successfully started! Please run `sudo cat /sys/kernel/tracing/trace_pipe` " +
		"to see output of the BPF program.")

	ticker := time.NewTicker(time.Second)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return nil
		case <-ticker.C:
			fmt.Fprint(os.Stderr, ".")
		}
	}
}
