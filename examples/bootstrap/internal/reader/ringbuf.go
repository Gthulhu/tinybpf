// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2020 Facebook

// Package reader prints bootstrap events from the ring buffer in the same format as the C version.
package reader

import (
	"context"
	"errors"
	"fmt"
	"io"
	"time"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/ringbuf"

	"github.com/kyleseneker/tinybpf/examples/bootstrap/internal/event"
)

// Run prints exec and exit events until the context is cancelled.
func Run(ctx context.Context, rb *ebpf.Map, out io.Writer) error {
	rd, err := ringbuf.NewReader(rb)
	if err != nil {
		return fmt.Errorf("create ring buffer reader: %w", err)
	}
	defer func() { _ = rd.Close() }()

	go func() {
		<-ctx.Done()
		_ = rd.Close()
	}()

	fmt.Fprintf(out, "%-8s %-5s %-16s %-7s %-7s %s\n", "TIME", "EVENT", "COMM", "PID", "PPID", "FILENAME/EXIT CODE")
	for {
		record, err := rd.Read()
		if err != nil {
			if errors.Is(err, ringbuf.ErrClosed) {
				return nil
			}
			return fmt.Errorf("read ring buffer: %w", err)
		}
		e, err := event.Decode(record.RawSample)
		if err != nil {
			fmt.Fprintf(out, "decode error: %v\n", err)
			continue
		}
		ts := time.Now().Format("15:04:05")
		if e.ExitEvent {
			fmt.Fprintf(out, "%-8s %-5s %-16s %-7d %-7d [%d]", ts, "EXIT", e.Comm, e.Pid, e.Ppid, e.ExitCode)
			if e.DurationNs != 0 {
				fmt.Fprintf(out, " (%dms)", e.DurationNs/1_000_000)
			}
			fmt.Fprintln(out)
		} else {
			fmt.Fprintf(out, "%-8s %-5s %-16s %-7d %-7d %s\n", ts, "EXEC", e.Comm, e.Pid, e.Ppid, e.Filename)
		}
	}
}
