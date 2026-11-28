// Package event decodes execsnoop records emitted by the BPF program.
package event

import (
	"bytes"
	"encoding/binary"
	"fmt"
	"strings"
)

const (
	// HeaderSize is the byte length of the fixed fields before the args buffer.
	HeaderSize = 40
	// MaxArgs is the number of argv entries the BPF program copies.
	MaxArgs = 20
)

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

// Decode parses a perf record: the fixed header followed by args_size bytes of NUL-separated strings.
func Decode(raw []byte) (Exec, error) {
	if len(raw) < HeaderSize {
		return Exec{}, fmt.Errorf("short perf record: got=%d want>=%d", len(raw), HeaderSize)
	}
	ev := Exec{
		Pid:       int32(binary.LittleEndian.Uint32(raw[0:4])),
		Ppid:      int32(binary.LittleEndian.Uint32(raw[4:8])),
		UID:       binary.LittleEndian.Uint32(raw[8:12]),
		Retval:    int32(binary.LittleEndian.Uint32(raw[12:16])),
		ArgsCount: int32(binary.LittleEndian.Uint32(raw[16:20])),
		Comm:      cString(raw[24:40]),
	}
	size := int(binary.LittleEndian.Uint32(raw[20:24]))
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

// ArgsString joins argv with spaces, marking truncation the way execsnoop does.
func (e Exec) ArgsString() string {
	s := strings.Join(e.Args, " ")
	if e.ArgsCount > MaxArgs {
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
