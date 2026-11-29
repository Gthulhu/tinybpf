//go:build linux

package loader

import (
	"errors"
	"fmt"
	"io"
	"unsafe"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/link"
	"golang.org/x/sys/unix"
)

// bpfRawTracepointOpen is the BPF_RAW_TRACEPOINT_OPEN command of bpf().
const bpfRawTracepointOpen = 17

// attach attaches an LSM program with a single bpf() call, since the program denies every call made after it takes
// effect. That rules out cilium/ebpf's link.AttachLSM, which reads the new link's info. Kernels that cannot create
// an LSM link (before 5.19) attach it through BPF_RAW_TRACEPOINT_OPEN, as libbpf does.
func attach(prog *ebpf.Program) (io.Closer, error) {
	lnk, err := link.AttachRawLink(link.RawLinkOptions{Program: prog, Attach: ebpf.AttachLSMMac})
	if err == nil {
		return lnk, nil
	}
	if !errors.Is(err, unix.EINVAL) {
		return nil, fmt.Errorf("attach LSM program: %w", err)
	}
	attr := struct {
		name   uint64
		progFd uint32
		_      uint32
	}{progFd: uint32(prog.FD())} //nolint:gosec // file descriptors are non-negative
	fd, _, errno := unix.Syscall(unix.SYS_BPF, bpfRawTracepointOpen, uintptr(unsafe.Pointer(&attr)), unsafe.Sizeof(attr))
	if errno != 0 {
		return nil, fmt.Errorf("attach LSM program with BPF_RAW_TRACEPOINT_OPEN: %w", errno)
	}
	return fdCloser(fd), nil
}

// fdCloser is an attachment held by a file descriptor; closing it detaches the program.
type fdCloser uintptr

// Close closes the file descriptor.
func (fd fdCloser) Close() error { return unix.Close(int(fd)) }
