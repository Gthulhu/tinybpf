package bpf

import (
	"testing"
	"unsafe"
)

func TestPtRegs(t *testing.T) {
	r := PtRegs{Regs: [31]uint64{10, 11, 12, 13, 14}}
	tests := []struct {
		name      string
		got, want uint64
	}{
		{"Parm1 is X0", r.Parm1(), 10},
		{"Parm2 is X1", r.Parm2(), 11},
		{"Parm3 is X2", r.Parm3(), 12},
		{"Parm4 is X3", r.Parm4(), 13},
		{"Parm5 is X4", r.Parm5(), 14},
		{"Ret is X0", r.Ret(), 10},
		{"GoArg1 is X0", r.GoArg1(), 10},
		{"GoArg2 is X1", r.GoArg2(), 11},
		{"GoArg3 is X2", r.GoArg3(), 12},
		{"GoArg4 is X3", r.GoArg4(), 13},
		{"GoArg5 is X4", r.GoArg5(), 14},
		{"GoResult is X0", r.GoResult(), 10},
		// struct user_pt_regs in arch/arm64/include/uapi/asm/ptrace.h.
		{"size of user_pt_regs", uint64(unsafe.Sizeof(r)), 272},
		{"offset of sp", uint64(unsafe.Offsetof(r.Sp)), 248},
		{"offset of pc", uint64(unsafe.Offsetof(r.Pc)), 256},
		// The system call argument registers in struct pt_regs (arch/arm64/include/asm/ptrace.h), as in libbpf's
		// bpf_tracing.h.
		{"syscall argument 1 is orig_x0", uint64(syscallArg1Off), 272},
		{"syscall argument 2 is x1", uint64(syscallArg2Off), 8},
		{"syscall argument 3 is x2", uint64(syscallArg3Off), 16},
		{"syscall argument 4 is x3", uint64(syscallArg4Off), 24},
		{"syscall argument 5 is x4", uint64(syscallArg5Off), 32},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if tt.got != tt.want {
				t.Errorf("got %d, want %d", tt.got, tt.want)
			}
		})
	}
}
