// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2022 Meta Platforms, Inc.

// Compiled by TinyGo; see profile_stub.go for the standard-Go IDE placeholder.
//
// A port of profile from libbpf-bootstrap (see LICENSE in this directory): on
// each perf event sample, the kernel and user stacks of the running task are
// sent to userspace through a ring buffer.

//go:build tinygo

package main

import "unsafe"

const (
	bpfMapTypeRingbuf = 27
	bpfFUserStack     = 1 << 8

	taskCommLen   = 16
	maxStackDepth = 128
)

type bpfMapDef struct {
	Type       uint32
	KeySize    uint32
	ValueSize  uint32
	MaxEntries uint32
	MapFlags   uint32
}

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
var events = bpfMapDef{
	Type:       bpfMapTypeRingbuf,
	MaxEntries: 256 * 1024,
}

// BPF helpers, declared without a body: tinybpf rewrites each call to the kernel helper
// named in snake case, such as bpfGetCurrentPidTgid to bpf_get_current_pid_tgid.
func bpfGetCurrentPidTgid() uint64
func bpfGetSmpProcessorID() uint32
func bpfRingbufReserve(ringbuf unsafe.Pointer, size uint64, flags uint64) unsafe.Pointer
func bpfRingbufSubmit(data unsafe.Pointer, flags uint64)
func bpfGetCurrentComm(buf unsafe.Pointer, size uint32) int64
func bpfGetStack(ctx unsafe.Pointer, buf unsafe.Pointer, size uint32, flags uint64) int64

// profile records the kernel and user stacks of the task running when the perf event fires.
//
//export profile
func profile(ctx unsafe.Pointer) int32 {
	pid := uint32(bpfGetCurrentPidTgid() >> 32)
	cpu := bpfGetSmpProcessorID()

	p := bpfRingbufReserve(unsafe.Pointer(&events), uint64(unsafe.Sizeof(stacktraceEvent{})), 0)
	if p == nil {
		return 1
	}
	e := (*stacktraceEvent)(p)
	e.Pid = pid
	e.CPUID = cpu
	if bpfGetCurrentComm(unsafe.Pointer(&e.Comm), taskCommLen) != 0 {
		e.Comm[0] = 0
	}
	e.KstackSz = int32(bpfGetStack(ctx, unsafe.Pointer(&e.Kstack), uint32(unsafe.Sizeof(e.Kstack)), 0))
	e.UstackSz = int32(bpfGetStack(ctx, unsafe.Pointer(&e.Ustack), uint32(unsafe.Sizeof(e.Ustack)), bpfFUserStack))

	bpfRingbufSubmit(p, 0)
	return 0
}

func main() {}
