// SPDX-License-Identifier: Apache-2.0
// Ported to Go from chapter7/hello.c in learning-ebpf by Liz Rice, with changes; see LICENSE.

// Command attach-types loads six programs that each report every exec, one of each attach type, prints their
// verifier logs, and prints each program's report of each exec, like chapter 7's hello from learning-ebpf.
package main

import (
	"context"
	"errors"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"syscall"

	"github.com/cilium/ebpf/perf"

	"github.com/kyleseneker/tinybpf/examples/attach-types/internal/event"
	"github.com/kyleseneker/tinybpf/examples/attach-types/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/attach-types.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	if err := run(objectPath); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run loads and attaches the programs, prints their verifier logs, and prints events until interrupted.
func run(objectPath string) error {
	loaded, err := loader.LoadAndAttach(objectPath)
	if err != nil {
		return fmt.Errorf("failed to load BPF object: %w", err)
	}
	defer loaded.Close()
	for _, log := range loaded.VerifierLogs() {
		fmt.Print(log)
	}

	// 8 pages per CPU, as the C version's perf_buffer__new.
	rd, err := perf.NewReader(loaded.Objects.Output, 8*os.Getpagesize())
	if err != nil {
		return fmt.Errorf("failed to create perf buffer: %w", err)
	}
	defer func() { _ = rd.Close() }()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	go func() {
		<-ctx.Done()
		_ = rd.Close()
	}()

	for {
		record, err := rd.Read()
		if err != nil {
			if errors.Is(err, perf.ErrClosed) {
				return nil
			}
			return fmt.Errorf("error polling perf buffer: %w", err)
		}
		if record.LostSamples > 0 {
			fmt.Println("lost event")
			continue
		}
		ev, err := event.Decode(record.RawSample)
		if err != nil {
			fmt.Println(err)
			continue
		}
		fmt.Println(ev)
	}
}
