// Compiled by TinyGo; see lsm_stub.go for the standard-Go IDE placeholder.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

// events is a ring buffer for sending file-open audit events to userspace.
var events = bpf.MapDef{
	Type:       bpf.MapTypeRingbuf,
	MaxEntries: 1 << 24,
}

type fileOpenEvent struct {
	Pid  uint32
	Uid  uint32
	Comm [16]byte
}

// lsm_file_open is an LSM hook that audits every file open.
//
//export lsm_file_open
func lsm_file_open(ctx unsafe.Pointer) int32 { //nolint:revive
	var ev fileOpenEvent
	ev.Pid = uint32(bpf.GetCurrentPidTgid() >> 32)
	ev.Uid = uint32(bpf.GetCurrentUIDGID())
	bpf.GetCurrentComm(unsafe.Pointer(&ev.Comm), 16)

	bpf.RingbufOutput(unsafe.Pointer(&events), unsafe.Pointer(&ev), uint64(unsafe.Sizeof(ev)), 0)

	return 0 // allow the operation
}

func main() {}
