//go:build linux

package loader

import (
	"errors"
	"fmt"
	"unsafe"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/link"
	"golang.org/x/sys/unix"
)

// perfEventLink is a program attached to a perf event, through a BPF link where the kernel supports one (5.15+)
// and the PERF_EVENT_IOC_SET_BPF ioctl otherwise, as libbpf's bpf_program__attach_perf_event does.
type perfEventLink struct {
	fd   int
	link *link.RawLink
}

// attachPerfEvent attaches prog to the perf event fd and enables the event; the link owns fd.
func attachPerfEvent(fd int, prog *ebpf.Program) (*perfEventLink, error) {
	l := &perfEventLink{fd: fd}
	raw, err := link.AttachRawLink(link.RawLinkOptions{Target: fd, Program: prog, Attach: ebpf.AttachPerfEvent})
	switch {
	case err == nil:
		l.link = raw
	case errors.Is(err, unix.EINVAL), errors.Is(err, ebpf.ErrNotSupported):
		if err := unix.IoctlSetInt(fd, unix.PERF_EVENT_IOC_SET_BPF, prog.FD()); err != nil {
			return nil, fmt.Errorf("PERF_EVENT_IOC_SET_BPF: %w", err)
		}
	default:
		return nil, fmt.Errorf("create perf event link: %w", err)
	}
	if err := unix.IoctlSetInt(fd, unix.PERF_EVENT_IOC_ENABLE, 0); err != nil {
		_ = l.Close()
		return nil, fmt.Errorf("PERF_EVENT_IOC_ENABLE: %w", err)
	}
	return l, nil
}

// Close detaches the program and closes the perf event.
func (l *perfEventLink) Close() error {
	var err error
	if l.link != nil {
		err = l.link.Close()
	}
	return errors.Join(err, unix.Close(l.fd))
}

// openSamplingEvent opens a perf event on cpu that samples every task freq times a second: CPU cycles, or the
// cpu-clock software event when sw is set, for machines without a hardware PMU such as most VMs.
func openSamplingEvent(cpu int, freq uint64, sw bool) (int, error) {
	attr := unix.PerfEventAttr{
		Type:   unix.PERF_TYPE_HARDWARE,
		Config: unix.PERF_COUNT_HW_CPU_CYCLES,
		Sample: freq,
		Bits:   unix.PerfBitFreq,
	}
	if sw {
		attr.Type, attr.Config = unix.PERF_TYPE_SOFTWARE, unix.PERF_COUNT_SW_CPU_CLOCK
	}
	attr.Size = uint32(unsafe.Sizeof(attr))
	fd, err := unix.PerfEventOpen(&attr, -1, cpu, -1, unix.PERF_FLAG_FD_CLOEXEC)
	if err != nil {
		if !sw && errors.Is(err, unix.ENOENT) {
			return -1, fmt.Errorf("open CPU cycles event on CPU %d (no hardware PMU? try --sw-event): %w", cpu, err)
		}
		return -1, fmt.Errorf("open perf event on CPU %d: %w", cpu, err)
	}
	return fd, nil
}
