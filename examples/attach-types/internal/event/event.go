// SPDX-License-Identifier: Apache-2.0
// Ported to Go from chapter7/hello.h and hello.c in learning-ebpf by Liz Rice, with changes; see LICENSE.

// Package event decodes the events that attach-types's programs send.
package event

import (
	"bytes"
	"encoding/binary"
	"fmt"
)

// Size is the byte length of an event, struct data_t in hello.h.
const Size = 52

// record is struct data_t, as the BPF programs write it.
type record struct {
	Pid     int32
	Uid     int32
	Command [16]byte
	Message [12]byte
	Path    [16]byte
}

// Event is one exec, as one of the programs reported it.
type Event struct {
	Pid     int32
	Uid     int32
	Command string
	Message string
	Path    string
}

// Decode parses a perf event into an Event.
func Decode(raw []byte) (Event, error) {
	var r record
	if len(raw) < Size || binary.Read(bytes.NewReader(raw), binary.NativeEndian, &r) != nil {
		return Event{}, fmt.Errorf("short perf event: got=%d want>=%d", len(raw), Size)
	}
	return Event{
		Pid:     r.Pid,
		Uid:     r.Uid,
		Command: cString(r.Command[:]),
		Message: cString(r.Message[:]),
		Path:    cString(r.Path[:]),
	}, nil
}

// String formats e as the C version's handle_event prints an event: pid, uid, command, path, and message.
func (e Event) String() string {
	return fmt.Sprintf("%-6d %-6d %-16s %-16s %s", e.Pid, e.Uid, e.Command, e.Path, e.Message)
}

// cString returns b up to its first NUL byte, or all of b if it has none.
func cString(b []byte) string {
	if i := bytes.IndexByte(b, 0); i >= 0 {
		b = b[:i]
	}
	return string(b)
}
