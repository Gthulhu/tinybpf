// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2021 Sartura

// Compiled by TinyGo; see kprobe_stub.go for the standard-Go IDE placeholder.
//
// A port of kprobe from libbpf-bootstrap (see LICENSE in this directory): a
// kprobe and a kretprobe on the kernel's unlink function print each unlink and
// its result to the kernel trace pipe.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

// Format strings for bpf.Printk must end in a NUL byte.
const (
	entryFormat = "KPROBE ENTRY pid = %d, filename = %s\n\x00"
	exitFormat  = "KPROBE EXIT: pid = %d, ret = %ld\n\x00"
)

// bpfCoreFilename names the struct filename field this program reads.
type bpfCoreFilename struct {
	Name *byte
}

// do_unlinkat prints the pid and filename of each unlink.
//
//export do_unlinkat
func do_unlinkat(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*bpf.PtRegs)(ctx)
	name := (*bpfCoreFilename)(unsafe.Pointer(uintptr(regs.Parm2())))
	pid := bpf.GetCurrentPidTgid() >> 32

	var filename *byte
	bpf.ProbeReadKernel(unsafe.Pointer(&filename), 8, unsafe.Pointer(&name.Name))
	bpf.Printk(entryFormat, pid, uint64(uintptr(unsafe.Pointer(filename))), 0)
	return 0
}

// do_unlinkat_exit prints the pid and return value of each unlink.
//
//export do_unlinkat_exit
func do_unlinkat_exit(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*bpf.PtRegs)(ctx)
	pid := bpf.GetCurrentPidTgid() >> 32
	// The unlink function returns an int; the upper half of the register is not part of it.
	ret := int64(int32(regs.Ret()))
	bpf.Printk(exitFormat, pid, uint64(ret), 0)
	return 0
}

func main() {}
