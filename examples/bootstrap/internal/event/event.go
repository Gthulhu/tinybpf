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

// Decode parses a ring buffer record into an Event.
func Decode(raw []byte) (Event, error) {
	if len(raw) < Size {
		return Event{}, fmt.Errorf("short ring buffer record: got=%d want>=%d", len(raw), Size)
	}
	return Event{
		Pid:        int32(binary.LittleEndian.Uint32(raw[0:4])),
		Ppid:       int32(binary.LittleEndian.Uint32(raw[4:8])),
		ExitCode:   binary.LittleEndian.Uint32(raw[8:12]),
		DurationNs: binary.LittleEndian.Uint64(raw[16:24]),
		Comm:       cString(raw[24:40]),
		Filename:   cString(raw[40:167]),
		ExitEvent:  raw[167] != 0,
	}, nil
}

func cString(b []byte) string {
	if i := bytes.IndexByte(b, 0); i >= 0 {
		return string(b[:i])
	}
	return string(b)
}
