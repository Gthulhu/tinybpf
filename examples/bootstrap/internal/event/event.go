// Package event decodes bootstrap records emitted by the BPF program.
package event

import (
	"bytes"
	"encoding/binary"
	"fmt"
)

// Size is the byte length of an event record, matching struct event in bootstrap.h.
const Size = 168

// Event mirrors the event struct in the BPF program.
type Event struct {
	Pid        int32
	Ppid       int32
	ExitCode   uint32
	DurationNs uint64
	Comm       string
	Filename   string
	ExitEvent  bool
}

// record is struct event from bootstrap.h, as the BPF program writes it.
type record struct {
	Pid        int32
	Ppid       int32
	ExitCode   uint32
	_          uint32
	DurationNs uint64
	Comm       [16]byte
	Filename   [127]byte
	ExitEvent  bool
}

// Decode parses a ring buffer record into an Event.
func Decode(raw []byte) (Event, error) {
	var r record
	if len(raw) < Size || binary.Read(bytes.NewReader(raw), binary.NativeEndian, &r) != nil {
		return Event{}, fmt.Errorf("short ring buffer record: got=%d want>=%d", len(raw), Size)
	}
	return Event{
		Pid:        r.Pid,
		Ppid:       r.Ppid,
		ExitCode:   r.ExitCode,
		DurationNs: r.DurationNs,
		Comm:       cString(r.Comm[:]),
		Filename:   cString(r.Filename[:]),
		ExitEvent:  r.ExitEvent,
	}, nil
}

func cString(b []byte) string {
	if i := bytes.IndexByte(b, 0); i >= 0 {
		return string(b[:i])
	}
	return string(b)
}
