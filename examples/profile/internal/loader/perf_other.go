//go:build !linux

package loader

import (
	"errors"

	"github.com/cilium/ebpf"
)

// perfEventLink is a program attached to a perf event, which only Linux has.
type perfEventLink struct{}

// Close does nothing off Linux.
func (l *perfEventLink) Close() error { return nil }

// attachPerfEvent is unsupported off Linux.
func attachPerfEvent(int, *ebpf.Program) (*perfEventLink, error) { return nil, errors.ErrUnsupported }

// openSamplingEvent is unsupported off Linux.
func openSamplingEvent(int, uint64, bool) (int, error) { return -1, errors.ErrUnsupported }
