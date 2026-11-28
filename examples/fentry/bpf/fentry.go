// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2021 Sartura

// Compiled by TinyGo; see fentry_stub.go for the standard-Go IDE placeholder.
//
// A port of fentry from libbpf-bootstrap (see LICENSE in this directory): an
// fentry and an fexit program on do_unlinkat print each unlink and its result
// to the kernel trace pipe.

//go:build tinygo

package main

import "unsafe"

// Format strings for bpf_trace_printk must end in a NUL byte.
const (
	entryFormat = "fentry: pid = %d, filename = %s\n\x00"
	exitFormat  = "fexit: pid = %d, filename = %s, ret = %ld\n\x00"
)

// bpfCoreFilename names the struct filename field this program reads.
type bpfCoreFilename struct {
	Name *byte
}

// unlinkatArgs is the fentry context for do_unlinkat(int dfd, struct filename *name): one 8-byte slot per argument.
type unlinkatArgs struct {
	Dfd  int64
	Name *bpfCoreFilename
}

// unlinkatExitArgs is the fexit context for do_unlinkat: the arguments, then the return value.
type unlinkatExitArgs struct {
	Dfd  int64
	Name *bpfCoreFilename
	Ret  int64
}

//go:extern bpf_get_current_pid_tgid
func bpfGetCurrentPidTgid() uint64

//go:extern bpf_trace_printk
func bpfTracePrintk(format unsafe.Pointer, formatSize uint32, arg1, arg2, arg3 uint64) int64

// printk writes to the kernel trace pipe, like bpf_printk with up to three arguments.
func printk(format string, arg1, arg2, arg3 uint64) {
	bpfTracePrintk(unsafe.Pointer(unsafe.StringData(format)), uint32(len(format)), arg1, arg2, arg3)
}

// do_unlinkat prints the pid and filename of each unlink.
//
//export do_unlinkat
func do_unlinkat(ctx unsafe.Pointer) int32 { //nolint:revive
	args := (*unlinkatArgs)(ctx)
	pid := bpfGetCurrentPidTgid() >> 32
	printk(entryFormat, pid, uint64(uintptr(unsafe.Pointer(args.Name.Name))), 0)
	return 0
}

// do_unlinkat_exit prints the pid, filename, and return value of each unlink.
//
//export do_unlinkat_exit
func do_unlinkat_exit(ctx unsafe.Pointer) int32 { //nolint:revive
	args := (*unlinkatExitArgs)(ctx)
	pid := bpfGetCurrentPidTgid() >> 32
	printk(exitFormat, pid, uint64(uintptr(unsafe.Pointer(args.Name.Name))), uint64(args.Ret))
	return 0
}

func main() {}
