//go:build tinygo

package bpf

import "unsafe"

// syscallArg reads the register at off in the struct pt_regs that a syscall function such as __x64_sys_execve takes
// as its only argument, which holds the registers the system call was made with. The struct is kernel memory, so it
// is read with bpf_probe_read_kernel, as libbpf's PT_REGS_PARMn_CORE_SYSCALL does.
func (r *PtRegs) syscallArg(off uintptr) uint64 {
	var v uint64
	ProbeReadKernel(unsafe.Pointer(&v), 8, unsafe.Pointer(uintptr(r.Parm1())+off))
	return v
}
