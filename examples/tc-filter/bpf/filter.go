// Compiled by TinyGo; see filter_stub.go for the standard-Go IDE placeholder.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

const (
	ethHLen    = 14
	ipProtoTCP = 6
	ipProtoUDP = 17
)

var blocked_ports = bpf.MapDef{
	Type:       bpf.MapTypeHash,
	KeySize:    2,
	ValueSize:  1,
	MaxEntries: 1024,
}

// classify_ingress is the TC classifier entry point. //export keeps TinyGo from
// eliminating it; tinybpf assigns the classifier ELF section.
//
//export classify_ingress
func classify_ingress(skb unsafe.Pointer) int32 {
	// Read IP protocol byte (offset ETH_HLEN + 9).
	var proto uint8
	if bpf.SkbLoadBytes(skb, ethHLen+9, unsafe.Pointer(&proto), 1) != 0 {
		return bpf.TCActOK
	}

	if proto != ipProtoTCP && proto != ipProtoUDP {
		return bpf.TCActOK
	}

	// IP header length is the low nibble of the first byte * 4.
	var ipVerIHL uint8
	if bpf.SkbLoadBytes(skb, ethHLen, unsafe.Pointer(&ipVerIHL), 1) != 0 {
		return bpf.TCActOK
	}
	ihl := uint32(ipVerIHL&0x0F) * 4

	// Destination port is at bytes 2-3 of the TCP/UDP header (network byte order).
	var dstPort uint16
	if bpf.SkbLoadBytes(skb, ethHLen+ihl+2, unsafe.Pointer(&dstPort), 2) != 0 {
		return bpf.TCActOK
	}

	val := bpf.MapLookupElem(unsafe.Pointer(&blocked_ports), unsafe.Pointer(&dstPort))
	if val != nil {
		return bpf.TCActShot
	}
	return bpf.TCActOK
}

func main() {}
