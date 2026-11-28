// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2020 Facebook

// Compiled by TinyGo; see bootstrap_stub.go for the standard-Go IDE placeholder.
//
// A port of bootstrap from libbpf-bootstrap (see LICENSE in this directory):
// sched_process_exec records when each process starts, and sched_process_exit
// reports how long it lived and its exit code.

//go:build tinygo

package main

import "unsafe"

const (
	bpfMapTypeHash    = 1
	bpfMapTypeRingbuf = 27
	bpfAny            = 0

	taskCommLen    = 16
	maxFilenameLen = 127
)

type bpfMapDef struct {
	Type       uint32
	KeySize    uint32
	ValueSize  uint32
	MaxEntries uint32
	MapFlags   uint32
}

// event matches struct event in libbpf-bootstrap's bootstrap.h.
type event struct {
	Pid        int32
	Ppid       int32
	ExitCode   uint32
	DurationNs uint64
	Comm       [taskCommLen]byte
	Filename   [maxFilenameLen]byte
	ExitEvent  bool
}

// execStart maps a pid to the time it called exec.
var execStart = bpfMapDef{
	Type:       bpfMapTypeHash,
	KeySize:    4,
	ValueSize:  8,
	MaxEntries: 8192,
}

// rb is the ring buffer for events sent to userspace.
var rb = bpfMapDef{
	Type:       bpfMapTypeRingbuf,
	MaxEntries: 256 * 1024,
}

// minDurationNs is set by the loader; when non-zero, only exits of processes that lived at least this long are reported.
var minDurationNs uint64

// bpfCoreTaskStruct names the task_struct fields this program reads.
type bpfCoreTaskStruct struct {
	ExitCode   int32
	Tgid       int32
	RealParent *bpfCoreTaskStruct
}

// bpfCoreTraceEventRawSchedProcessExec names the sched_process_exec tracepoint field this program reads.
type bpfCoreTraceEventRawSchedProcessExec struct {
	__data_loc_filename uint32 //nolint:revive // kernel field name
}

//go:extern bpf_get_current_pid_tgid
func bpfGetCurrentPidTgid() uint64

//go:extern bpf_ktime_get_ns
func bpfKtimeGetNs() uint64

//go:extern bpf_map_update_elem
func bpfMapUpdateElem(mapPtr, key, value unsafe.Pointer, flags uint64) int64

//go:extern bpf_map_lookup_elem
func bpfMapLookupElem(mapPtr, key unsafe.Pointer) unsafe.Pointer

//go:extern bpf_map_delete_elem
func bpfMapDeleteElem(mapPtr, key unsafe.Pointer) int64

//go:extern bpf_ringbuf_reserve
func bpfRingbufReserve(ringbuf unsafe.Pointer, size uint64, flags uint64) unsafe.Pointer

//go:extern bpf_ringbuf_submit
func bpfRingbufSubmit(data unsafe.Pointer, flags uint64)

//go:extern bpf_get_current_task
func bpfGetCurrentTask() unsafe.Pointer

//go:extern bpf_probe_read_kernel
func bpfProbeReadKernel(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_probe_read_kernel_str
func bpfProbeReadKernelStr(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_get_current_comm
func bpfGetCurrentComm(buf unsafe.Pointer, size uint32) int64

// parentTgid reads task->real_parent->tgid.
func parentTgid(task *bpfCoreTaskStruct) int32 {
	var parent *bpfCoreTaskStruct
	var tgid int32
	bpfProbeReadKernel(unsafe.Pointer(&parent), 8, unsafe.Pointer(&task.RealParent))
	bpfProbeReadKernel(unsafe.Pointer(&tgid), 4, unsafe.Pointer(&parent.Tgid))
	return tgid
}

// handle_exec records the exec time and, unless a minimum duration is set, reports the exec.
//
//export handle_exec
func handle_exec(ctx unsafe.Pointer) int32 { //nolint:revive
	pid := uint32(bpfGetCurrentPidTgid() >> 32)
	ts := bpfKtimeGetNs()
	bpfMapUpdateElem(unsafe.Pointer(&execStart), unsafe.Pointer(&pid), unsafe.Pointer(&ts), bpfAny)

	if minDurationNs != 0 {
		return 0
	}

	p := bpfRingbufReserve(unsafe.Pointer(&rb), uint64(unsafe.Sizeof(event{})), 0)
	if p == nil {
		return 0
	}
	e := (*event)(p)
	task := (*bpfCoreTaskStruct)(bpfGetCurrentTask())

	e.ExitEvent = false
	e.Pid = int32(pid)
	e.Ppid = parentTgid(task)
	bpfGetCurrentComm(unsafe.Pointer(&e.Comm), taskCommLen)

	tp := (*bpfCoreTraceEventRawSchedProcessExec)(ctx)
	fnameOff := uintptr(tp.__data_loc_filename & 0xFFFF)
	bpfProbeReadKernelStr(unsafe.Pointer(&e.Filename), maxFilenameLen, unsafe.Pointer(uintptr(ctx)+fnameOff))

	bpfRingbufSubmit(p, 0)
	return 0
}

// handle_exit reports how long an exiting process lived and its exit code.
//
//export handle_exit
func handle_exit(ctx unsafe.Pointer) int32 { //nolint:revive
	id := bpfGetCurrentPidTgid()
	pid := uint32(id >> 32)
	tid := uint32(id)
	if pid != tid {
		return 0
	}

	var durationNs uint64
	if start := bpfMapLookupElem(unsafe.Pointer(&execStart), unsafe.Pointer(&pid)); start != nil {
		durationNs = bpfKtimeGetNs() - *(*uint64)(start)
	} else if minDurationNs != 0 {
		return 0
	}
	bpfMapDeleteElem(unsafe.Pointer(&execStart), unsafe.Pointer(&pid))

	if minDurationNs != 0 && durationNs < minDurationNs {
		return 0
	}

	p := bpfRingbufReserve(unsafe.Pointer(&rb), uint64(unsafe.Sizeof(event{})), 0)
	if p == nil {
		return 0
	}
	e := (*event)(p)
	task := (*bpfCoreTaskStruct)(bpfGetCurrentTask())

	e.ExitEvent = true
	e.DurationNs = durationNs
	e.Pid = int32(pid)
	e.Ppid = parentTgid(task)
	var exitCode int32
	bpfProbeReadKernel(unsafe.Pointer(&exitCode), 4, unsafe.Pointer(&task.ExitCode))
	e.ExitCode = uint32(exitCode>>8) & 0xff
	bpfGetCurrentComm(unsafe.Pointer(&e.Comm), taskCommLen)

	bpfRingbufSubmit(p, 0)
	return 0
}

func main() {}
