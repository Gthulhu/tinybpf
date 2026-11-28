// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2020 Slava Bacherikov and the BCC authors

// Compiled by TinyGo; see execsnoop_stub.go for the standard-Go IDE placeholder.
//
// A port of execsnoop from BCC's libbpf-tools (see LICENSE in this directory):
// the sys_enter_execve tracepoint collects the filename and argv into a per-pid
// map entry, and sys_exit_execve adds the return value and comm and emits the event.

//go:build tinygo

package main

import "unsafe"

const (
	bpfMapTypeHash           = 1
	bpfMapTypePerfEventArray = 4

	bpfNoExist     = 1
	bpfFCurrentCPU = 0xFFFFFFFF

	taskCommLen    = 16
	argSize        = 128
	totalMaxArgs   = 60
	defaultMaxArgs = 20
	fullMaxArgsArr = totalMaxArgs * argSize
	lastArg        = fullMaxArgsArr - argSize

	invalidUID = 0xFFFFFFFF
)

type bpfMapDef struct {
	Type       uint32
	KeySize    uint32
	ValueSize  uint32
	MaxEntries uint32
	MapFlags   uint32
}

// event matches struct event in libbpf-tools' execsnoop.h.
type event struct {
	Pid       int32
	Ppid      int32
	UID       uint32
	Retval    int32
	ArgsCount int32
	ArgsSize  uint32
	Comm      [taskCommLen]byte
	Args      [fullMaxArgsArr]byte
}

// execs holds the in-progress event for each pid between execve entry and exit.
var execs = bpfMapDef{
	Type:       bpfMapTypeHash,
	KeySize:    4,
	ValueSize:  uint32(unsafe.Sizeof(event{})),
	MaxEntries: 10240,
}

// events is a perf event array for sending completed events to userspace.
var events = bpfMapDef{
	Type:      bpfMapTypePerfEventArray,
	KeySize:   4,
	ValueSize: 4,
}

// Filters the loader can set before load.
var (
	targUID      uint32 = invalidUID
	ignoreFailed uint32 = 1
	maxArgs      uint32 = defaultMaxArgs
)

// emptyEvent is the zero value used to create each map entry.
var emptyEvent event

// bpfCoreTaskStruct names the task_struct fields this program reads.
type bpfCoreTaskStruct struct {
	Tgid       int32
	RealParent *bpfCoreTaskStruct
}

// sysEnterExecve matches the sys_enter_execve tracepoint format.
type sysEnterExecve struct {
	_        [16]byte
	Filename uint64
	Argv     uint64
}

// sysExitExecve matches the sys_exit_execve tracepoint format.
type sysExitExecve struct {
	_   [16]byte
	Ret int64
}

//go:extern bpf_get_current_uid_gid
func bpfGetCurrentUidGid() uint64

//go:extern bpf_get_current_pid_tgid
func bpfGetCurrentPidTgid() uint64

//go:extern bpf_map_update_elem
func bpfMapUpdateElem(mapPtr, key, value unsafe.Pointer, flags uint64) int64

//go:extern bpf_map_lookup_elem
func bpfMapLookupElem(mapPtr, key unsafe.Pointer) unsafe.Pointer

//go:extern bpf_map_delete_elem
func bpfMapDeleteElem(mapPtr, key unsafe.Pointer) int64

//go:extern bpf_get_current_task
func bpfGetCurrentTask() unsafe.Pointer

//go:extern bpf_probe_read_kernel
func bpfProbeReadKernel(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_probe_read_user
func bpfProbeReadUser(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_probe_read_user_str
func bpfProbeReadUserStr(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_get_current_comm
func bpfGetCurrentComm(buf unsafe.Pointer, size uint32) int64

//go:extern bpf_perf_event_output
func bpfPerfEventOutput(ctx, mapPtr unsafe.Pointer, flags uint64, data unsafe.Pointer, size uint64) int64

// execve_enter records the filename and argv of a starting execve.
//
//export execve_enter
func execve_enter(ctx unsafe.Pointer) int32 { //nolint:revive
	args := (*sysEnterExecve)(ctx)
	uid := uint32(bpfGetCurrentUidGid())
	if targUID != invalidUID && targUID != uid {
		return 0
	}
	id := bpfGetCurrentPidTgid()
	pid := uint32(id)
	if bpfMapUpdateElem(unsafe.Pointer(&execs), unsafe.Pointer(&pid), unsafe.Pointer(&emptyEvent), bpfNoExist) != 0 {
		return 0
	}
	p := bpfMapLookupElem(unsafe.Pointer(&execs), unsafe.Pointer(&pid))
	if p == nil {
		return 0
	}
	e := (*event)(p)
	e.Pid = int32(id >> 32)
	e.UID = uid

	task := (*bpfCoreTaskStruct)(bpfGetCurrentTask())
	var parent *bpfCoreTaskStruct
	bpfProbeReadKernel(unsafe.Pointer(&parent), 8, unsafe.Pointer(&task.RealParent))
	bpfProbeReadKernel(unsafe.Pointer(&e.Ppid), 4, unsafe.Pointer(&parent.Tgid))

	ret := bpfProbeReadUserStr(unsafe.Pointer(&e.Args[0]), argSize, unsafe.Pointer(uintptr(args.Filename)))
	if ret < 0 {
		return 0
	}
	if ret <= argSize {
		e.ArgsSize += uint32(ret)
	} else {
		e.Args[0] = 0
		e.ArgsSize++
	}
	e.ArgsCount++

	argv := uintptr(args.Argv)
	var argp uintptr
	for i := uintptr(1); i < totalMaxArgs && i < uintptr(maxArgs); i++ {
		bpfProbeReadUser(unsafe.Pointer(&argp), 8, unsafe.Pointer(argv+i*8))
		if argp == 0 {
			return 0
		}
		if e.ArgsSize > lastArg {
			return 0
		}
		ret = bpfProbeReadUserStr(unsafe.Pointer(&e.Args[e.ArgsSize]), argSize, unsafe.Pointer(argp))
		if ret < 0 {
			return 0
		}
		e.ArgsCount++
		e.ArgsSize += uint32(ret)
	}
	// One more read tells userspace whether argv was truncated.
	bpfProbeReadUser(unsafe.Pointer(&argp), 8, unsafe.Pointer(argv+uintptr(maxArgs)*8))
	if argp == 0 {
		return 0
	}
	e.ArgsCount++
	return 0
}

// execve_exit adds the return value and comm to the pending event and emits it.
//
//export execve_exit
func execve_exit(ctx unsafe.Pointer) int32 { //nolint:revive
	args := (*sysExitExecve)(ctx)
	uid := uint32(bpfGetCurrentUidGid())
	if targUID != invalidUID && targUID != uid {
		return 0
	}
	pid := uint32(bpfGetCurrentPidTgid())
	p := bpfMapLookupElem(unsafe.Pointer(&execs), unsafe.Pointer(&pid))
	if p == nil {
		return 0
	}
	e := (*event)(p)
	ret := int32(args.Ret)
	if ignoreFailed == 0 || ret >= 0 {
		e.Retval = ret
		bpfGetCurrentComm(unsafe.Pointer(&e.Comm), taskCommLen)
		size := uint64(unsafe.Offsetof(e.Args)) + uint64(e.ArgsSize)
		if size <= uint64(unsafe.Sizeof(*e)) {
			bpfPerfEventOutput(ctx, unsafe.Pointer(&events), bpfFCurrentCPU, p, size)
		}
	}
	bpfMapDeleteElem(unsafe.Pointer(&execs), unsafe.Pointer(&pid))
	return 0
}

func main() {}
