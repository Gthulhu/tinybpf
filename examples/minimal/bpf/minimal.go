// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2020 Facebook

// Compiled by TinyGo; see minimal_stub.go for the standard-Go IDE placeholder.
//
// A port of minimal from libbpf-bootstrap (see LICENSE in this directory): a tracepoint program prints a line to the
// kernel trace pipe each time the loader's process calls write().

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

// myPid is the loader's pid, which it sets before loading, so the program handles only its write() calls.
var myPid int32

// handle_tp prints the pid of each write() from the loader's process.
//
//export handle_tp
func handle_tp(ctx unsafe.Pointer) int32 { //nolint:revive
	pid := int32(bpf.GetCurrentPidTgid() >> 32)

	if pid != myPid {
		return 0
	}

	bpf.Printk("BPF triggered from PID %d.\n\x00", uint64(pid), 0, 0)

	return 0
}

func main() {}
