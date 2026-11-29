//go:build !linux

package loader

import (
	"errors"
	"io"

	"github.com/cilium/ebpf"
)

// attach is unsupported off Linux, which alone has LSM programs.
func attach(*ebpf.Program) (io.Closer, error) { return nil, errors.ErrUnsupported }
