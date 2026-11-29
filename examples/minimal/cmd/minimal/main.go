// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2020 Facebook

// Command minimal attaches a program to the write() system call's tracepoint that prints a line to the kernel trace
// pipe for each write() from this process, then writes a dot to stderr every second, like minimal from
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

	"github.com/kyleseneker/tinybpf/examples/minimal/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/minimal.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	if err := run(objectPath); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run attaches the program for this process's writes, then triggers it every second until interrupted.
func run(objectPath string) error {
	// Ensure the BPF program only handles write() syscalls from this process.
	loaded, err := loader.LoadAndAttach(objectPath, int32(os.Getpid())) //nolint:gosec // pid_max is at most 2^22
	if err != nil {
		return err
	}
	defer loaded.Close()

	fmt.Println("Successfully started! Please run `sudo cat /sys/kernel/tracing/trace_pipe` " +
		"to see output of the BPF programs.")

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	ticker := time.NewTicker(time.Second)
	defer ticker.Stop()
	for {
		// Trigger the BPF program.
		fmt.Fprint(os.Stderr, ".")
		select {
		case <-ctx.Done():
			return nil
		case <-ticker.C:
		}
	}
}
