// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2021 Sartura

// Compiled by TinyGo; see kprobe_stub.go for the standard-Go IDE placeholder.
//
// A port of kprobe from libbpf-bootstrap (see LICENSE in this directory): a
// kprobe and a kretprobe on the kernel's unlink function print each unlink and
// its result to the kernel trace pipe.

//go:build tinygo

package main

import "unsafe"

// Format strings for bpf_trace_printk must end in a NUL byte.
const (
	entryFormat = "KPROBE ENTRY pid = %d, filename = %s\n\x00"
	exitFormat  = "KPROBE EXIT: pid = %d, ret = %ld\n\x00"
)

// bpfCoreFilename names the struct filename field this program reads.
type bpfCoreFilename struct {
	Name *byte
}

// BPF helpers, declared without a body: tinybpf rewrites each call to the kernel helper
// named in snake case, such as bpfGetCurrentPidTgid to bpf_get_current_pid_tgid.
func bpfGetCurrentPidTgid() uint64
func bpfProbeReadKernel(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64
func bpfTracePrintk(format unsafe.Pointer, formatSize uint32, arg1, arg2, arg3 uint64) int64

// printk writes to the kernel trace pipe, like bpf_printk with up to three arguments.
func printk(format string, arg1, arg2, arg3 uint64) {
	bpfTracePrintk(unsafe.Pointer(unsafe.StringData(format)), uint32(len(format)), arg1, arg2, arg3)
}

// do_unlinkat prints the pid and filename of each unlink.
//
//export do_unlinkat
func do_unlinkat(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*ptRegs)(ctx)
	name := (*bpfCoreFilename)(unsafe.Pointer(uintptr(regs.parm2())))
	pid := bpfGetCurrentPidTgid() >> 32

	var filename *byte
	bpfProbeReadKernel(unsafe.Pointer(&filename), 8, unsafe.Pointer(&name.Name))
	printk(entryFormat, pid, uint64(uintptr(unsafe.Pointer(filename))), 0)
	return 0
}

// do_unlinkat_exit prints the pid and return value of each unlink.
//
//export do_unlinkat_exit
func do_unlinkat_exit(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*ptRegs)(ctx)
	pid := bpfGetCurrentPidTgid() >> 32
	// The unlink function returns an int; the upper half of the register is not part of it.
	ret := int64(int32(regs.rc()))
	printk(exitFormat, pid, uint64(ret), 0)
	return 0
}

func main() {}
