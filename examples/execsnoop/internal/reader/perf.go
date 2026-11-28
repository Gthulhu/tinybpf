// Package reader prints execsnoop events from the perf event array.
package reader

import (
	"context"
	"errors"
	"fmt"
	"io"
	"time"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/perf"

	"github.com/kyleseneker/tinybpf/examples/execsnoop/internal/event"
)

// Run prints exec events until the context is cancelled; maxArgs is the limit the BPF program was loaded with.
func Run(ctx context.Context, eventsMap *ebpf.Map, out io.Writer, maxArgs int) error {
	rd, err := perf.NewReader(eventsMap, 64*1024)
	if err != nil {
		return fmt.Errorf("create perf reader: %w", err)
	}
	defer func() { _ = rd.Close() }()

	go func() {
		<-ctx.Done()
		_ = rd.Close()
	}()

	fmt.Fprintf(out, "%-8s %-16s %-7s %-7s %3s %s\n", "TIME", "PCOMM", "PID", "PPID", "RET", "ARGS")
	for {
		record, err := rd.Read()
		if err != nil {
			if errors.Is(err, perf.ErrClosed) {
				return nil
			}
			return fmt.Errorf("read perf event: %w", err)
		}
		if record.LostSamples > 0 {
			fmt.Fprintf(out, "lost %d samples\n", record.LostSamples)
			continue
		}
		ev, err := event.Decode(record.RawSample)
		if err != nil {
			fmt.Fprintf(out, "decode error: %v\n", err)
			continue
		}
		fmt.Fprintf(out, "%-8s %-16s %-7d %-7d %3d %s\n",
			time.Now().Format("15:04:05"), ev.Comm, ev.Pid, ev.Ppid, ev.Retval, ev.ArgsString(maxArgs))
	}
}
