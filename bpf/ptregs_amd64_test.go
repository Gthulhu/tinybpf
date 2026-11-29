package bpf

import (
	"testing"
	"unsafe"
)

func TestPtRegs(t *testing.T) {
	r := PtRegs{Di: 1, Si: 2, Dx: 3, Cx: 4, R8: 5, Ax: 6, Bx: 7}
	tests := []struct {
		name      string
		got, want uint64
	}{
		{"Parm1 is RDI", r.Parm1(), 1},
		{"Parm2 is RSI", r.Parm2(), 2},
		{"Parm3 is RDX", r.Parm3(), 3},
		{"Parm4 is RCX", r.Parm4(), 4},
		{"Parm5 is R8", r.Parm5(), 5},
		{"Ret is RAX", r.Ret(), 6},
		{"GoArg1 is RAX", r.GoArg1(), 6},
		{"GoArg2 is RBX", r.GoArg2(), 7},
		{"GoArg3 is RCX", r.GoArg3(), 4},
		{"GoArg4 is RDI", r.GoArg4(), 1},
		{"GoArg5 is RSI", r.GoArg5(), 2},
		{"GoResult is RAX", r.GoResult(), 6},
		// struct pt_regs in arch/x86/include/uapi/asm/ptrace.h.
		{"size of pt_regs", uint64(unsafe.Sizeof(r)), 168},
		{"offset of ax", uint64(unsafe.Offsetof(r.Ax)), 80},
		{"offset of si", uint64(unsafe.Offsetof(r.Si)), 104},
		{"offset of di", uint64(unsafe.Offsetof(r.Di)), 112},
		{"offset of sp", uint64(unsafe.Offsetof(r.Sp)), 152},
		// The system call argument registers, as in libbpf's bpf_tracing.h.
		{"syscall argument 1 is di", uint64(syscallArg1Off), 112},
		{"syscall argument 2 is si", uint64(syscallArg2Off), 104},
		{"syscall argument 3 is dx", uint64(syscallArg3Off), 96},
		{"syscall argument 4 is r10", uint64(syscallArg4Off), 56},
		{"syscall argument 5 is r8", uint64(syscallArg5Off), 72},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if tt.got != tt.want {
				t.Errorf("got %d, want %d", tt.got, tt.want)
			}
		})
	}
}
