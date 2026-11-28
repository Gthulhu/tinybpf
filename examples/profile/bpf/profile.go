// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2022 Meta Platforms, Inc.

// Compiled by TinyGo; see profile_stub.go for the standard-Go IDE placeholder.
//
// A port of profile from libbpf-bootstrap (see LICENSE in this directory): on
// each perf event sample, the kernel and user stacks of the running task are
// sent to userspace through a ring buffer.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

const (
	taskCommLen   = 16
	maxStackDepth = 128
)

// stacktraceEvent matches struct stacktrace_event in libbpf-bootstrap's profile.h.
type stacktraceEvent struct {
	Pid      uint32
	CPUID    uint32
	Comm     [taskCommLen]byte
	KstackSz int32
	UstackSz int32
	Kstack   [maxStackDepth]uint64
	Ustack   [maxStackDepth]uint64
}

// events is the ring buffer for stack samples sent to userspace.
var events = bpf.MapDef{
	Type:       bpf.MapTypeRingbuf,
	MaxEntries: 256 * 1024,
}

// profile records the kernel and user stacks of the task running when the perf event fires.
//
//export profile
func profile(ctx unsafe.Pointer) int32 {
	pid := uint32(bpf.GetCurrentPidTgid() >> 32)
	cpu := bpf.GetSmpProcessorID()

	p := bpf.RingbufReserve(unsafe.Pointer(&events), uint64(unsafe.Sizeof(stacktraceEvent{})), 0)
	if p == nil {
		return 1
	}
	e := (*stacktraceEvent)(p)
	e.Pid = pid
	e.CPUID = cpu
	if bpf.GetCurrentComm(unsafe.Pointer(&e.Comm), taskCommLen) != 0 {
		e.Comm[0] = 0
	}
	e.KstackSz = int32(bpf.GetStack(ctx, unsafe.Pointer(&e.Kstack), uint32(unsafe.Sizeof(e.Kstack)), 0))
	e.UstackSz = int32(bpf.GetStack(ctx, unsafe.Pointer(&e.Ustack), uint32(unsafe.Sizeof(e.Ustack)), bpf.FUserStack))

	bpf.RingbufSubmit(p, 0)
	return 0
}

func main() {}
