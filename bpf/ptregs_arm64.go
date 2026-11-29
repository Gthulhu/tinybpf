package bpf

import "unsafe"

// PtRegs is the start of struct pt_regs on arm64 (struct user_pt_regs): the context of kprobes and uprobes.
type PtRegs struct {
	Regs   [31]uint64
	Sp     uint64
	Pc     uint64
	Pstate uint64
}

// Parm1 returns a probed C function's first argument, like libbpf's PT_REGS_PARM1.
func (r *PtRegs) Parm1() uint64 { return r.Regs[0] }

// Parm2 returns a probed C function's second argument, like PT_REGS_PARM2.
func (r *PtRegs) Parm2() uint64 { return r.Regs[1] }

// Parm3 returns a probed C function's third argument, like PT_REGS_PARM3.
func (r *PtRegs) Parm3() uint64 { return r.Regs[2] }

// Parm4 returns a probed C function's fourth argument, like PT_REGS_PARM4.
func (r *PtRegs) Parm4() uint64 { return r.Regs[3] }

// Parm5 returns a probed C function's fifth argument, like PT_REGS_PARM5.
func (r *PtRegs) Parm5() uint64 { return r.Regs[4] }

// Ret returns a C function's return value in a kretprobe or uretprobe, like PT_REGS_RC.
func (r *PtRegs) Ret() uint64 { return r.Regs[0] }

// Offsets in struct pt_regs of the registers holding a system call's arguments: orig_x0, which follows struct
// user_pt_regs and keeps the first argument after x0 takes the result, then x1 to x4.
const (
	syscallArg1Off = unsafe.Sizeof(PtRegs{})
	syscallArg2Off = unsafe.Offsetof(PtRegs{}.Regs) + 1*8
	syscallArg3Off = unsafe.Offsetof(PtRegs{}.Regs) + 2*8
	syscallArg4Off = unsafe.Offsetof(PtRegs{}.Regs) + 3*8
	syscallArg5Off = unsafe.Offsetof(PtRegs{}.Regs) + 4*8
)

// SyscallParm1 returns a system call's first argument in a kprobe on its syscall function, like PT_REGS_PARM1_SYSCALL.
func (r *PtRegs) SyscallParm1() uint64 { return r.syscallArg(syscallArg1Off) }

// SyscallParm2 returns a system call's second argument, like PT_REGS_PARM2_SYSCALL.
func (r *PtRegs) SyscallParm2() uint64 { return r.syscallArg(syscallArg2Off) }

// SyscallParm3 returns a system call's third argument, like PT_REGS_PARM3_SYSCALL.
func (r *PtRegs) SyscallParm3() uint64 { return r.syscallArg(syscallArg3Off) }

// SyscallParm4 returns a system call's fourth argument, like PT_REGS_PARM4_SYSCALL.
func (r *PtRegs) SyscallParm4() uint64 { return r.syscallArg(syscallArg4Off) }

// SyscallParm5 returns a system call's fifth argument, like PT_REGS_PARM5_SYSCALL.
func (r *PtRegs) SyscallParm5() uint64 { return r.syscallArg(syscallArg5Off) }

// GoArg1 returns a probed Go function's first integer argument, which Go's register ABI passes in X0, as C does.
func (r *PtRegs) GoArg1() uint64 { return r.Regs[0] }

// GoArg2 returns a probed Go function's second integer argument, in X1.
func (r *PtRegs) GoArg2() uint64 { return r.Regs[1] }

// GoArg3 returns a probed Go function's third integer argument, in X2.
func (r *PtRegs) GoArg3() uint64 { return r.Regs[2] }

// GoArg4 returns a probed Go function's fourth integer argument, in X3.
func (r *PtRegs) GoArg4() uint64 { return r.Regs[3] }

// GoArg5 returns a probed Go function's fifth integer argument, in X4.
func (r *PtRegs) GoArg5() uint64 { return r.Regs[4] }

// GoResult returns a Go function's first integer result, in X0, from a uprobe on one of its return instructions.
// Go functions cannot take uretprobes; see examples/uprobe.
func (r *PtRegs) GoResult() uint64 { return r.Regs[0] }
