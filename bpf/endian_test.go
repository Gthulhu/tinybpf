package bpf

import (
	"encoding/binary"
	"testing"
)

func TestByteOrder(t *testing.T) {
	tests := []struct {
		name string
		v16  uint16
		v32  uint32
	}{
		{"ETH_P_IP", 0x0800, 0x0a000001},
		{"symmetric", 0x0101, 0x01020201},
		{"high bits", 0xff00, 0xff000000},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			// A value in network byte order reads back unchanged when stored in host order and read as big-endian.
			b16 := binary.NativeEndian.AppendUint16(nil, Htons(tt.v16))
			if got := binary.BigEndian.Uint16(b16); got != tt.v16 {
				t.Errorf("Htons(%#x) stored in host order reads %#x as big-endian", tt.v16, got)
			}
			b32 := binary.NativeEndian.AppendUint32(nil, Htonl(tt.v32))
			if got := binary.BigEndian.Uint32(b32); got != tt.v32 {
				t.Errorf("Htonl(%#x) stored in host order reads %#x as big-endian", tt.v32, got)
			}
			if Ntohs(Htons(tt.v16)) != tt.v16 || Ntohl(Htonl(tt.v32)) != tt.v32 {
				t.Errorf("Ntohs/Ntohl do not invert Htons/Htonl for %#x/%#x", tt.v16, tt.v32)
			}
		})
	}
}
