// Package event decodes execsnoop records emitted by the BPF program.
package event

import (
	"bytes"
	"encoding/binary"
	"fmt"
	"strings"
)

// HeaderSize is the byte length of the fixed fields before the args buffer.
const HeaderSize = 40

// Exec mirrors the event struct in the BPF program, with args decoded.
type Exec struct {
	Pid       int32
	Ppid      int32
	UID       uint32
	Retval    int32
	ArgsCount int32
	Comm      string
	Args      []string
}

// header is the fixed part of struct event from execsnoop.h, as the BPF program writes it.
type header struct {
	Pid       int32
	Ppid      int32
	UID       uint32
	Retval    int32
	ArgsCount int32
	ArgsSize  uint32
	Comm      [16]byte
}

// Decode parses a perf record: the fixed header followed by args_size bytes of NUL-separated strings.
func Decode(raw []byte) (Exec, error) {
	var h header
	if len(raw) < HeaderSize || binary.Read(bytes.NewReader(raw), binary.NativeEndian, &h) != nil {
		return Exec{}, fmt.Errorf("short perf record: got=%d want>=%d", len(raw), HeaderSize)
	}
	ev := Exec{
		Pid:       h.Pid,
		Ppid:      h.Ppid,
		UID:       h.UID,
		Retval:    h.Retval,
		ArgsCount: h.ArgsCount,
		Comm:      cString(h.Comm[:]),
	}
	size := int(h.ArgsSize)
	if HeaderSize+size > len(raw) {
		return Exec{}, fmt.Errorf("args size %d exceeds record length %d", size, len(raw))
	}
	for _, arg := range bytes.Split(raw[HeaderSize:HeaderSize+size], []byte{0}) {
		if len(arg) > 0 {
			ev.Args = append(ev.Args, string(arg))
		}
	}
	return ev, nil
}

// ArgsString joins argv with spaces, marking truncation past maxArgs the way execsnoop does.
func (e Exec) ArgsString(maxArgs int) string {
	s := strings.Join(e.Args, " ")
	if int(e.ArgsCount) > maxArgs {
		s += " ..."
	}
	return s
}

func cString(b []byte) string {
	if i := bytes.IndexByte(b, 0); i >= 0 {
		return string(b[:i])
	}
	return string(b)
}
