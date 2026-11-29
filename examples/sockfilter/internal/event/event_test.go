package event

import (
	"bytes"
	"encoding/binary"
	"net/netip"
	"testing"
)

func TestDecode(t *testing.T) {
	tests := []struct {
		name    string
		record  record
		size    int // bytes of the encoded record to decode; 0 for all of it
		want    Packet
		wantErr bool
	}{
		{
			name: "UDP between loopback ports",
			record: record{
				SrcAddr: [4]byte{127, 0, 0, 1}, DstAddr: [4]byte{127, 0, 0, 1},
				SrcPort: [2]byte{0x9c, 0x41}, DstPort: [2]byte{0x9c, 0x42}, IPProto: 17, Ifindex: 1,
			},
			want: Packet{
				Src: netip.MustParseAddrPort("127.0.0.1:40001"), Dst: netip.MustParseAddrPort("127.0.0.1:40002"),
				IPProto: 17, Ifindex: 1,
			},
		},
		{
			name:    "short record",
			size:    10,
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
			if got != tt.want {
				t.Errorf("Decode() = %+v, want %+v", got, tt.want)
			}
		})
	}
}

func TestProtoName(t *testing.T) {
	tests := []struct {
		proto uint32
		want  string
	}{
		{6, "TCP"},
		{17, "UDP"},
		{1, "ICMP"},
		{200, "200"},
	}
	for _, tt := range tests {
		t.Run(tt.want, func(t *testing.T) {
			if got := ProtoName(tt.proto); got != tt.want {
				t.Errorf("ProtoName(%d) = %q, want %q", tt.proto, got, tt.want)
			}
		})
	}
}
