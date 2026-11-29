// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2022 Jacky Yin

// Package event decodes sockfilter records emitted by the BPF program.
package event

import (
	"bytes"
	"encoding/binary"
	"fmt"
	"net/netip"
)

// Size is the byte length of a record, matching struct so_event in sockfilter.h.
const Size = 24

// PacketHost is PACKET_HOST, the packet type of a packet addressed to this host.
const PacketHost = 0

// record is struct so_event from sockfilter.h, as the BPF program writes it; addresses and ports are in network
// byte order.
type record struct {
	SrcAddr [4]byte
	DstAddr [4]byte
	SrcPort [2]byte
	DstPort [2]byte
	IPProto uint32
	PktType uint32
	Ifindex uint32
}

// Packet is one IPv4 packet the socket filter saw.
type Packet struct {
	Src, Dst netip.AddrPort
	IPProto  uint32
	PktType  uint32
	Ifindex  uint32
}

// Decode parses a ring buffer record into a Packet.
func Decode(raw []byte) (Packet, error) {
	var r record
	if len(raw) < Size || binary.Read(bytes.NewReader(raw), binary.NativeEndian, &r) != nil {
		return Packet{}, fmt.Errorf("short ring buffer record: got=%d want>=%d", len(raw), Size)
	}
	return Packet{
		Src:     netip.AddrPortFrom(netip.AddrFrom4(r.SrcAddr), binary.BigEndian.Uint16(r.SrcPort[:])),
		Dst:     netip.AddrPortFrom(netip.AddrFrom4(r.DstAddr), binary.BigEndian.Uint16(r.DstPort[:])),
		IPProto: r.IPProto,
		PktType: r.PktType,
		Ifindex: r.Ifindex,
	}, nil
}

// ipProtoNames names the IP protocols the C version names, from include/uapi/linux/in.h.
var ipProtoNames = map[uint32]string{
	0: "IP", 1: "ICMP", 2: "IGMP", 4: "IPIP", 6: "TCP", 8: "EGP", 12: "PUP", 17: "UDP", 22: "IDP", 29: "TP",
	33: "DCCP", 41: "IPV6", 46: "RSVP", 47: "GRE", 50: "ESP", 51: "AH", 92: "MTP", 94: "BEETPH", 98: "ENCAP",
	103: "PIM", 108: "COMP", 132: "SCTP", 136: "UDPLITE", 137: "MPLS", 255: "RAW",
}

// ProtoName returns the name of an IP protocol number, or the number when it has none.
func ProtoName(proto uint32) string {
	if name, ok := ipProtoNames[proto]; ok {
		return name
	}
	return fmt.Sprint(proto)
}
