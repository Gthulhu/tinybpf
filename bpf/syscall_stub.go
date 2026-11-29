//go:build !tinygo

package bpf

// syscallArg panics outside a BPF program; see syscall.go.
func (r *PtRegs) syscallArg(uintptr) uint64 { panic(errNotBPF) }
