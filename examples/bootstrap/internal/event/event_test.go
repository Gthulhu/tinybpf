package event

import (
	"encoding/binary"
	"testing"
)

func TestDecodeExit(t *testing.T) {
	raw := make([]byte, Size)
	binary.LittleEndian.PutUint32(raw[0:4], 4242)
	binary.LittleEndian.PutUint32(raw[4:8], 1)
	binary.LittleEndian.PutUint32(raw[8:12], 3)
	binary.LittleEndian.PutUint64(raw[16:24], 1_500_000_000)
	copy(raw[24:40], "sleep\x00")
	raw[167] = 1

	ev, err := Decode(raw)
	if err != nil {
		t.Fatal(err)
	}
	want := Event{Pid: 4242, Ppid: 1, ExitCode: 3, DurationNs: 1_500_000_000, Comm: "sleep", ExitEvent: true}
	if ev != want {
		t.Fatalf("got %+v, want %+v", ev, want)
	}
}

func TestDecodeExec(t *testing.T) {
	raw := make([]byte, Size)
	copy(raw[24:40], "sleep\x00")
	copy(raw[40:167], "/bin/sleep\x00")
	ev, err := Decode(raw)
	if err != nil {
		t.Fatal(err)
	}
	if ev.ExitEvent || ev.Filename != "/bin/sleep" {
		t.Fatalf("got %+v", ev)
	}
}

func TestDecodeShort(t *testing.T) {
	if _, err := Decode(make([]byte, Size-1)); err == nil {
		t.Fatal("want error for short record")
	}
}
