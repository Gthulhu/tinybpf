package event

import (
	"bytes"
	"encoding/binary"
	"slices"
	"testing"
)

func TestDecode(t *testing.T) {
	tests := []struct {
		name    string
		record  record
		size    int // bytes of the encoded record to decode; 0 for all of it
		want    Sample
		wantErr bool
	}{
		{
			name: "kernel stack, user stack error",
			record: record{
				Pid: 42, CPUID: 3, Comm: [16]byte{'b', 'u', 'r', 'n'}, KstackSz: 16, UstackSz: -14,
				Kstack: [MaxStackDepth]uint64{0xffffffff81000010, 0xffffffff81000020},
			},
			want: Sample{Pid: 42, CPU: 3, Comm: "burn", Kstack: []uint64{0xffffffff81000010, 0xffffffff81000020}},
		},
		{
			name:   "user stack only",
			record: record{Pid: 7, UstackSz: 8, Ustack: [MaxStackDepth]uint64{0x401000}},
			want:   Sample{Pid: 7, Ustack: []uint64{0x401000}},
		},
		{
			name:    "short record",
			record:  record{Pid: 1},
			size:    100,
			wantErr: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			var buf bytes.Buffer
			if err := binary.Write(&buf, binary.NativeEndian, &tt.record); err != nil {
				t.Fatal(err)
			}
			if buf.Len() != Size {
				t.Fatalf("record is %d bytes, want %d", buf.Len(), Size)
			}
			raw := buf.Bytes()
			if tt.size > 0 {
				raw = raw[:tt.size]
			}
			got, err := Decode(raw)
			if tt.wantErr {
				if err == nil {
					t.Fatal("expected error")
				}
				return
			}
			if err != nil {
				t.Fatal(err)
			}
			if got.Pid != tt.want.Pid || got.CPU != tt.want.CPU || got.Comm != tt.want.Comm ||
				!slices.Equal(got.Kstack, tt.want.Kstack) || !slices.Equal(got.Ustack, tt.want.Ustack) {
				t.Errorf("Decode() = %+v, want %+v", got, tt.want)
			}
			if (got.Kstack == nil) != (tt.want.Kstack == nil) || (got.Ustack == nil) != (tt.want.Ustack == nil) {
				t.Errorf("a stack the kernel did not capture must be nil: got %+v", got)
			}
		})
	}
}
