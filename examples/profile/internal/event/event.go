// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2022 Meta Platforms, Inc.

// Package event decodes profile records emitted by the BPF program.
package event

import (
	"bytes"
	"encoding/binary"
	"fmt"
)

// MaxStackDepth is the most frames recorded per stack, MAX_STACK_DEPTH in profile.h.
const MaxStackDepth = 128

// Size is the byte length of a record, matching struct stacktrace_event in profile.h.
const Size = 2080

// record is struct stacktrace_event from profile.h, as the BPF program writes it.
type record struct {
	Pid      uint32
	CPUID    uint32
	Comm     [16]byte
	KstackSz int32
	UstackSz int32
	Kstack   [MaxStackDepth]uint64
	Ustack   [MaxStackDepth]uint64
}

// Sample is one stack sample: the stacks are nil when the kernel could not capture them.
type Sample struct {
	Pid    uint32
	CPU    uint32
	Comm   string
	Kstack []uint64
	Ustack []uint64
}

// Decode parses a ring buffer record into a Sample.
func Decode(raw []byte) (Sample, error) {
	var r record
	if len(raw) < Size || binary.Read(bytes.NewReader(raw), binary.NativeEndian, &r) != nil {
		return Sample{}, fmt.Errorf("short ring buffer record: got=%d want>=%d", len(raw), Size)
	}
	comm := r.Comm[:]
	if i := bytes.IndexByte(comm, 0); i >= 0 {
		comm = comm[:i]
	}
	return Sample{
		Pid:    r.Pid,
		CPU:    r.CPUID,
		Comm:   string(comm),
		Kstack: frames(r.Kstack[:], r.KstackSz),
		Ustack: frames(r.Ustack[:], r.UstackSz),
	}, nil
}

// frames returns the addresses bpf_get_stack wrote, given the byte count it returned, or nil for an error.
func frames(stack []uint64, size int32) []uint64 {
	n := int(size) / 8
	if n <= 0 {
		return nil
	}
	return stack[:min(n, len(stack))]
}
