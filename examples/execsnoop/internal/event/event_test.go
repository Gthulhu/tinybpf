package event

import (
	"encoding/binary"
	"testing"
)

func record(args string, count int32) []byte {
	raw := make([]byte, HeaderSize+len(args))
	binary.LittleEndian.PutUint32(raw[0:4], 4242)
	binary.LittleEndian.PutUint32(raw[4:8], 1)
	binary.LittleEndian.PutUint32(raw[8:12], 1000)
	binary.LittleEndian.PutUint32(raw[16:20], uint32(count))
	binary.LittleEndian.PutUint32(raw[20:24], uint32(len(args)))
	copy(raw[24:40], "ls\x00")
	copy(raw[HeaderSize:], args)
	return raw
}

func TestDecode(t *testing.T) {
	ev, err := Decode(record("/bin/ls\x00-la\x00/tmp\x00", 3))
	if err != nil {
		t.Fatal(err)
	}
	if ev.Pid != 4242 || ev.Ppid != 1 || ev.UID != 1000 || ev.Comm != "ls" {
		t.Fatalf("header = %+v", ev)
	}
	if got := ev.ArgsString(); got != "/bin/ls -la /tmp" {
		t.Fatalf("args = %q", got)
	}
}

func TestDecodeTruncated(t *testing.T) {
	ev, err := Decode(record("/bin/true\x00", MaxArgs+1))
	if err != nil {
		t.Fatal(err)
	}
	if got := ev.ArgsString(); got != "/bin/true ..." {
		t.Fatalf("args = %q", got)
	}
}

func TestDecodeErrors(t *testing.T) {
	if _, err := Decode(make([]byte, HeaderSize-1)); err == nil {
		t.Error("short record: want error")
	}
	raw := record("x\x00", 1)
	binary.LittleEndian.PutUint32(raw[20:24], 999)
	if _, err := Decode(raw); err == nil {
		t.Error("args size past record: want error")
	}
}
