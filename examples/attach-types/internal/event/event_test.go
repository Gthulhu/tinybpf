package event

import (
	"bytes"
	"encoding/binary"
	"testing"
)

// encode writes r as a BPF program sends it.
func encode(r record) []byte {
	var buf bytes.Buffer
	_ = binary.Write(&buf, binary.NativeEndian, r) // cannot fail for a fixed-size struct
	return buf.Bytes()
}

// b16 returns s in a NUL-padded 16-byte field, as the BPF programs write the command and path.
func b16(s string) (f [16]byte) {
	copy(f[:], s)
	return f
}

// b12 returns s in a NUL-padded 12-byte field, as the BPF programs write the message.
func b12(s string) (f [12]byte) {
	copy(f[:], s)
	return f
}

func TestDecode(t *testing.T) {
	tests := []struct {
		name    string
		raw     []byte
		want    Event
		wantStr string
		wantErr bool
	}{
		{
			name: "event",
			raw: encode(record{
				Pid: 4242, Uid: 0, Command: b16("sh"), Message: b12("sys_execve"), Path: b16("/bin/true"),
			}),
			want:    Event{Pid: 4242, Uid: 0, Command: "sh", Message: "sys_execve", Path: "/bin/true"},
			wantStr: "4242   0      sh               /bin/true        sys_execve",
		},
		{
			name: "fields that fill their arrays have no NUL",
			raw: encode(record{
				Pid: 1, Uid: 1000, Command: b16("0123456789abcdef"), Message: b12("message_full"),
				Path: b16("/a/path/of/16ch"),
			}),
			want:    Event{Pid: 1, Uid: 1000, Command: "0123456789abcdef", Message: "message_full", Path: "/a/path/of/16ch"},
			wantStr: "1      1000   0123456789abcdef /a/path/of/16ch  message_full",
		},
		{
			name:    "perf events can be longer than the record",
			raw:     append(encode(record{Pid: 7, Message: b12("tp_execve")}), 0, 0, 0, 0),
			want:    Event{Pid: 7, Message: "tp_execve"},
			wantStr: "7      0                                        tp_execve",
		},
		{
			name:    "short",
			raw:     make([]byte, Size-1),
			wantErr: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got, err := Decode(tt.raw)
			if (err != nil) != tt.wantErr {
				t.Fatalf("err = %v, wantErr %v", err, tt.wantErr)
			}
			if got != tt.want {
				t.Errorf("Decode() = %+v, want %+v", got, tt.want)
			}
			if !tt.wantErr && got.String() != tt.wantStr {
				t.Errorf("String() = %q, want %q", got.String(), tt.wantStr)
			}
		})
	}
}
