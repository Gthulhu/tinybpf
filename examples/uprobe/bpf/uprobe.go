// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2020 Facebook

// Compiled by TinyGo; see uprobe_stub.go for the standard-Go IDE placeholder.
//
// A port of uprobe from libbpf-bootstrap (see LICENSE in this directory):
// uprobes on two functions of the uprobe command print each call's arguments,
// and uprobes on their return instructions print the results, to the kernel
// trace pipe.

//go:build tinygo

package main

import "unsafe"

// Format strings for bpf_trace_printk must end in a NUL byte.
const (
	addEntryFormat = "uprobed_add ENTRY: a = %d, b = %d\x00"
	addExitFormat  = "uprobed_add EXIT: return = %d\x00"
	subEntryFormat = "uprobed_sub ENTRY: a = %d, b = %d\x00"
	subExitFormat  = "uprobed_sub EXIT: return = %d\x00"
)

// BPF helpers, declared without a body: tinybpf rewrites each call to the kernel helper
// named in snake case, such as bpfGetCurrentPidTgid to bpf_get_current_pid_tgid.
func bpfTracePrintk(format unsafe.Pointer, formatSize uint32, arg1, arg2, arg3 uint64) int64

// printk writes to the kernel trace pipe, like bpf_printk with up to three arguments.
func printk(format string, arg1, arg2, arg3 uint64) {
	bpfTracePrintk(unsafe.Pointer(unsafe.StringData(format)), uint32(len(format)), arg1, arg2, arg3)
}

// uprobe_add prints the arguments of each uprobedAdd call.
//
//export uprobe_add
func uprobe_add(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*ptRegs)(ctx)
	printk(addEntryFormat, regs.goArg1(), regs.goArg2(), 0)
	return 0
}

// uretprobe_add prints the result of each uprobedAdd call, from a uprobe on one of its return instructions.
//
//export uretprobe_add
func uretprobe_add(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*ptRegs)(ctx)
	printk(addExitFormat, regs.goResult(), 0, 0)
	return 0
}

// uprobe_sub prints the arguments of each uprobedSub call.
//
//export uprobe_sub
func uprobe_sub(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*ptRegs)(ctx)
	printk(subEntryFormat, regs.goArg1(), regs.goArg2(), 0)
	return 0
}

// uretprobe_sub prints the result of each uprobedSub call, from a uprobe on one of its return instructions.
//
//export uretprobe_sub
func uretprobe_sub(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*ptRegs)(ctx)
	printk(subExitFormat, regs.goResult(), 0, 0)
	return 0
}

func main() {}
