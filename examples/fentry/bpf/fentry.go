// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2021 Sartura

// Compiled by TinyGo; see fentry_stub.go for the standard-Go IDE placeholder.
//
// A port of fentry from libbpf-bootstrap (see LICENSE in this directory): an
// fentry and an fexit program on the kernel's unlink function print each
// unlink and its result to the kernel trace pipe.

//go:build tinygo

package main

import "unsafe"

// Format strings for bpf_trace_printk must end in a NUL byte.
const (
	entryFormat = "fentry: pid = %d, filename = %s\n\x00"
	exitFormat  = "fexit: pid = %d, filename = %s, ret = %ld\n\x00"
)

const (
	bpfMapTypeHash = 1
	bpfAny         = 0

	filenameLen = 256
)

type bpfMapDef struct {
	Type       uint32
	KeySize    uint32
	ValueSize  uint32
	MaxEntries uint32
	MapFlags   uint32
}

// names holds each thread's filename from fentry until fexit. Before Linux 7.0 the unlink function releases the
// struct filename before it returns, so fexit cannot read it there.
var names = bpfMapDef{
	Type:       bpfMapTypeHash,
	KeySize:    4,
	ValueSize:  filenameLen,
	MaxEntries: 10240,
}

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

//go:extern bpf_probe_read_kernel_str
func bpfProbeReadKernelStr(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_map_update_elem
func bpfMapUpdateElem(mapPtr, key, value unsafe.Pointer, flags uint64) int64

//go:extern bpf_map_lookup_elem
func bpfMapLookupElem(mapPtr, key unsafe.Pointer) unsafe.Pointer

//go:extern bpf_map_delete_elem
func bpfMapDeleteElem(mapPtr, key unsafe.Pointer) int64

//go:extern bpf_trace_printk
func bpfTracePrintk(format unsafe.Pointer, formatSize uint32, arg1, arg2, arg3 uint64) int64

// printk writes to the kernel trace pipe, like bpf_printk with up to three arguments.
func printk(format string, arg1, arg2, arg3 uint64) {
	bpfTracePrintk(unsafe.Pointer(unsafe.StringData(format)), uint32(len(format)), arg1, arg2, arg3)
}

// do_unlinkat prints the pid and filename of each unlink and saves the filename for do_unlinkat_exit.
//
//export do_unlinkat
func do_unlinkat(ctx unsafe.Pointer) int32 { //nolint:revive
	args := (*unlinkatArgs)(ctx)
	id := bpfGetCurrentPidTgid()
	tid := uint32(id)
	printk(entryFormat, id>>32, uint64(uintptr(unsafe.Pointer(args.Name.Name))), 0)

	var name [filenameLen]byte
	bpfProbeReadKernelStr(unsafe.Pointer(&name), filenameLen, unsafe.Pointer(args.Name.Name))
	bpfMapUpdateElem(unsafe.Pointer(&names), unsafe.Pointer(&tid), unsafe.Pointer(&name), bpfAny)
	return 0
}

// do_unlinkat_exit prints the pid, saved filename, and return value of each unlink.
//
//export do_unlinkat_exit
func do_unlinkat_exit(ctx unsafe.Pointer) int32 { //nolint:revive
	args := (*unlinkatExitArgs)(ctx)
	id := bpfGetCurrentPidTgid()
	tid := uint32(id)
	name := bpfMapLookupElem(unsafe.Pointer(&names), unsafe.Pointer(&tid))
	if name == nil {
		return 0
	}
	// The unlink function returns an int; the upper half of the 8-byte slot is not part of it.
	ret := int64(int32(args.Ret))
	printk(exitFormat, id>>32, uint64(uintptr(name)), uint64(ret))
	bpfMapDeleteElem(unsafe.Pointer(&names), unsafe.Pointer(&tid))
	return 0
}

func main() {}
