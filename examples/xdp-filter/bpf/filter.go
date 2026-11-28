// Compiled by TinyGo; see filter_stub.go for the standard-Go IDE placeholder.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

const (
	ethPIPv4 = 0x0800

	ethHLen      = 14 // sizeof(ethhdr)
	ethProtoOff  = 12 // offset of h_proto within ethhdr
	ipSrcAddrOff = 12 // offset of src_addr within iphdr
)

// blocklist is a hash map keyed by IPv4 source address (4 bytes).
// Userspace inserts addresses to block; the XDP program drops matching packets.
var blocklist = bpf.MapDef{
	Type:       bpf.MapTypeHash,
	KeySize:    4,
	ValueSize:  4,
	MaxEntries: 1024,
}

// xdp_filter drops packets whose IPv4 source address is in the blocklist map.
//
// Uses bpf_xdp_load_bytes for verifier-friendly bounds-safe packet reads
// rather than raw pointer arithmetic on md.Data.
//
//export xdp_filter
func xdp_filter(ctx unsafe.Pointer) int32 {
	var proto uint16
	if bpf.XDPLoadBytes(ctx, ethProtoOff, unsafe.Pointer(&proto), 2) != 0 {
		return bpf.XDPPass
	}
	if ntohs(proto) != ethPIPv4 {
		return bpf.XDPPass
	}

	var srcAddr uint32
	if bpf.XDPLoadBytes(ctx, ethHLen+ipSrcAddrOff, unsafe.Pointer(&srcAddr), 4) != 0 {
		return bpf.XDPPass
	}

	if bpf.MapLookupElem(unsafe.Pointer(&blocklist), unsafe.Pointer(&srcAddr)) != nil {
		return bpf.XDPDrop
	}
	return bpf.XDPPass
}

func ntohs(v uint16) uint16 {
	return (v >> 8) | (v << 8)
}
