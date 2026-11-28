// Compiled by TinyGo; see sched_stub.go for the standard-Go IDE placeholder.

//go:build tinygo

package main

import "unsafe"

const (
	bpfMapTypePerfEventArray = 4
)

type bpfMapDef struct {
	Type       uint32
	KeySize    uint32
	ValueSize  uint32
	MaxEntries uint32
	MapFlags   uint32
}

// events is a perf event array for sending exec events to userspace.
var events = bpfMapDef{
	Type:       bpfMapTypePerfEventArray,
	KeySize:    4,
	ValueSize:  4,
	MaxEntries: 128,
}

// bpfCoreTaskStruct names the task_struct fields this program reads; offsets are relocated via BTF at load time.
type bpfCoreTaskStruct struct {
	Pid  int32
	Tgid int32
}

type execEvent struct {
	Pid  uint32
	Tgid uint32
	Comm [16]byte
}

//go:extern bpf_get_current_task
func bpfGetCurrentTask() unsafe.Pointer

//go:extern bpf_probe_read_kernel
func bpfProbeReadKernel(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

//go:extern bpf_get_current_comm
func bpfGetCurrentComm(buf unsafe.Pointer, size uint32) int32

//go:extern bpf_perf_event_output
func bpfPerfEventOutput(ctx unsafe.Pointer, mapPtr unsafe.Pointer, flags uint64, data unsafe.Pointer, size uint32) int64

//go:extern bpf_core_field_exists
func bpfCoreFieldExists(field unsafe.Pointer) int32

// raw_tracepoint_sched_process_exec fires on every execve and reads pid/tgid via CO-RE.
//
//export raw_tracepoint_sched_process_exec
func raw_tracepoint_sched_process_exec(ctx unsafe.Pointer) int32 { //nolint:revive
	task := (*bpfCoreTaskStruct)(bpfGetCurrentTask())
	if task == nil {
		return 0
	}

	var ev execEvent
	bpfProbeReadKernel(unsafe.Pointer(&ev.Pid), 4, unsafe.Pointer(&task.Pid))
	if bpfCoreFieldExists(unsafe.Pointer(&task.Tgid)) != 0 {
		bpfProbeReadKernel(unsafe.Pointer(&ev.Tgid), 4, unsafe.Pointer(&task.Tgid))
	}
	bpfGetCurrentComm(unsafe.Pointer(&ev.Comm), 16)

	bpfPerfEventOutput(ctx, unsafe.Pointer(&events), 0xFFFFFFFF, unsafe.Pointer(&ev), uint32(unsafe.Sizeof(ev)))

	return 0
}

func main() {}
