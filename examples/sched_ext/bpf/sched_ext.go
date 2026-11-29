// SPDX-License-Identifier: MIT
// Copyright (c) 2017 Nathan Sweet
// Copyright (c) 2018, 2019 Cloudflare
// Copyright (c) 2019 Authors of Cilium

// Compiled by TinyGo; see sched_ext_stub.go for the standard-Go IDE placeholder.
//
// A port of sched_ext from cilium/ebpf's examples (see LICENSE in this directory): a sched_ext scheduler that sets
// only its name, so the kernel's default operations schedule every task.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

// bpfCoreSchedExtOps is struct sched_ext_ops, a sched_ext scheduler's operations, with the one member this
// scheduler sets. The loader copies each member into the kernel's struct by name.
type bpfCoreSchedExtOps struct {
	Name [128]byte
}

// minimalSched is the scheduler, a struct_ops map that the command attaches.
var minimalSched = bpfCoreSchedExtOps{
	Name: [128]byte{'m', 'i', 'n', 'i', 'm', 'a', 'l'},
}

func main() {
	// Declare minimalSched a struct_ops map, as SEC(".struct_ops.link") does in C.
	bpf.StructOps(unsafe.Pointer(&minimalSched))
}
