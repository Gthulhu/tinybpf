// SPDX-License-Identifier: MIT
// Copyright (c) 2017 Nathan Sweet
// Copyright (c) 2018, 2019 Cloudflare
// Copyright (c) 2019 Authors of Cilium

// Compiled by TinyGo; see cgroup_skb_stub.go for the standard-Go IDE placeholder.
//
// A port of cgroup_skb from cilium/ebpf's examples (see LICENSE in this directory): a cgroup egress program counts
// the packets that processes in the cgroup send.

//go:build tinygo

package main

import (
	"sync/atomic"
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

// pktCount is an array map with a single entry, the packet count.
var pktCount = bpf.MapDef{
	Type:       bpf.MapTypeArray,
	KeySize:    4,
	ValueSize:  8,
	MaxEntries: 1,
}

// count_egress_packets counts each packet that a process in the cgroup sends, and allows it.
//
//export count_egress_packets
func count_egress_packets(skb unsafe.Pointer) int32 { //nolint:revive
	key := uint32(0)
	initVal := uint64(1)

	count := (*uint64)(bpf.MapLookupElem(unsafe.Pointer(&pktCount), unsafe.Pointer(&key)))
	if count == nil {
		bpf.MapUpdateElem(unsafe.Pointer(&pktCount), unsafe.Pointer(&key), unsafe.Pointer(&initVal), bpf.Any)
		return 1
	}
	atomic.AddUint64(count, 1)

	return 1
}

func main() {}
