package event

import (
	"bytes"
	"encoding/binary"
	"testing"
)

func TestDecode(t *testing.T) {
	r := record{Pid: 42, CPUID: 3, KstackSz: 16, UstackSz: -14}
	copy(r.Comm[:], "burn")
	r.Kstack[0], r.Kstack[1] = 0xffffffff81000010, 0xffffffff81000020
	var buf bytes.Buffer
	if err := binary.Write(&buf, binary.NativeEndian, &r); err != nil {
		t.Fatal(err)
	}
	if buf.Len() != Size {
		t.Fatalf("record is %d bytes, want %d", buf.Len(), Size)
	}
	s, err := Decode(buf.Bytes())
	if err != nil {
		t.Fatal(err)
	}
	if s.Pid != 42 || s.CPU != 3 || s.Comm != "burn" {
		t.Errorf("got pid %d cpu %d comm %q", s.Pid, s.CPU, s.Comm)
	}
	if len(s.Kstack) != 2 || s.Kstack[1] != 0xffffffff81000020 {
		t.Errorf("kernel stack = %x", s.Kstack)
	}
	if s.Ustack != nil {
		t.Errorf("user stack = %x, want nil for an error size", s.Ustack)
	}
	if _, err := Decode(buf.Bytes()[:100]); err == nil {
		t.Error("expected an error for a short record")
	}
}
