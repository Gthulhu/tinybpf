// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2022 Facebook

// Command profile samples the kernel and user stacks of every CPU and prints them symbolized, like profile from
// libbpf-bootstrap.
package main

import (
	"context"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"os/signal"
	"syscall"

	"github.com/cilium/ebpf/ringbuf"

	"github.com/kyleseneker/tinybpf/examples/profile/internal/event"
	"github.com/kyleseneker/tinybpf/examples/profile/internal/loader"
	"github.com/kyleseneker/tinybpf/examples/profile/internal/symbolize"
)

func main() {
	var objectPath string
	var freq int
	var swEvent bool
	flag.StringVar(&objectPath, "object", "build/profile.bpf.o", "Path to BPF object built by tinybpf.")
	flag.IntVar(&freq, "f", 1, "Sampling frequency.")
	flag.BoolVar(&swEvent, "sw-event", false, "Use software event for triggering stack trace capture.")
	flag.Parse()

	if err := run(objectPath, max(freq, 1), swEvent); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run attaches the program and prints each stack sample until interrupted.
func run(objectPath string, freq int, swEvent bool) error {
	sym, err := symbolize.New()
	if err != nil {
		return err
	}
	loaded, err := loader.LoadAndAttach(objectPath, freq, swEvent)
	if err != nil {
		return fmt.Errorf("failed to load/attach: %w", err)
	}
	defer loaded.Close()

	rd, err := ringbuf.NewReader(loaded.Objects.Events)
	if err != nil {
		return fmt.Errorf("create ring buffer reader: %w", err)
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
			if errors.Is(err, ringbuf.ErrClosed) {
				return nil
			}
			return fmt.Errorf("read ring buffer: %w", err)
		}
		s, err := event.Decode(record.RawSample)
		if err != nil {
			fmt.Fprintf(os.Stderr, "decode: %v\n", err)
			continue
		}
		printSample(os.Stdout, sym, s)
	}
}

// printSample prints a sample's symbolized stacks in the C version's format.
func printSample(w io.Writer, sym *symbolize.Symbolizer, s event.Sample) {
	if s.Kstack == nil && s.Ustack == nil {
		return
	}
	fmt.Fprintf(w, "COMM: %s (pid=%d) @ CPU %d\n", s.Comm, s.Pid, s.CPU)
	if s.Kstack != nil {
		fmt.Fprintln(w, "Kernel:")
		printStack(w, s.Kstack, sym.Kernel.Symbolize)
	} else {
		fmt.Fprintln(w, "No Kernel Stack")
	}
	if s.Ustack != nil {
		fmt.Fprintln(w, "Userspace:")
		printStack(w, s.Ustack, func(addr uint64) (symbolize.Symbol, bool) { return sym.User(int(s.Pid), addr) })
	} else {
		fmt.Fprintln(w, "No Userspace Stack")
	}
	fmt.Fprintln(w)
}

// printStack prints one line per frame: the address, then the function and source line when known. Every frame
// after the first is a return address, just past its call, so it is resolved at addr-1 to name the call's line.
func printStack(w io.Writer, stack []uint64, resolve func(uint64) (symbolize.Symbol, bool)) {
	for i, addr := range stack {
		at := addr
		if i > 0 {
			at--
		}
		s, ok := resolve(at)
		if !ok {
			fmt.Fprintf(w, "%016x: <no-symbol>\n", addr)
			continue
		}
		fmt.Fprintf(w, "%016x: %s @ 0x%x+0x%x", addr, s.Name, s.Addr, addr-s.Addr)
		if s.File != "" {
			fmt.Fprintf(w, " %s:%d", s.File, s.Line)
		}
		fmt.Fprintln(w)
		for _, in := range s.Inlined {
			fmt.Fprintf(w, "%16s  %s @ %s:%d [inlined]\n", "", in.Name, in.File, in.Line)
		}
	}
}
