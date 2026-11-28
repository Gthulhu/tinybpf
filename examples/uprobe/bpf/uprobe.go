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

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

// Format strings for bpf.Printk must end in a NUL byte.
const (
	addEntryFormat = "uprobed_add ENTRY: a = %d, b = %d\x00"
	addExitFormat  = "uprobed_add EXIT: return = %d\x00"
	subEntryFormat = "uprobed_sub ENTRY: a = %d, b = %d\x00"
	subExitFormat  = "uprobed_sub EXIT: return = %d\x00"
)

// uprobe_add prints the arguments of each uprobedAdd call.
//
//export uprobe_add
func uprobe_add(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*bpf.PtRegs)(ctx)
	bpf.Printk(addEntryFormat, regs.GoArg1(), regs.GoArg2(), 0)
	return 0
}

// uretprobe_add prints the result of each uprobedAdd call, from a uprobe on one of its return instructions.
//
//export uretprobe_add
func uretprobe_add(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*bpf.PtRegs)(ctx)
	bpf.Printk(addExitFormat, regs.GoResult(), 0, 0)
	return 0
}

// uprobe_sub prints the arguments of each uprobedSub call.
//
//export uprobe_sub
func uprobe_sub(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*bpf.PtRegs)(ctx)
	bpf.Printk(subEntryFormat, regs.GoArg1(), regs.GoArg2(), 0)
	return 0
}

// uretprobe_sub prints the result of each uprobedSub call, from a uprobe on one of its return instructions.
//
//export uretprobe_sub
func uretprobe_sub(ctx unsafe.Pointer) int32 { //nolint:revive
	regs := (*bpf.PtRegs)(ctx)
	bpf.Printk(subExitFormat, regs.GoResult(), 0, 0)
	return 0
}

func main() {}
