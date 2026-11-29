package bpf

import "unsafe"

// PtRegs is struct pt_regs on x86-64: the context of kprobes and uprobes.
type PtRegs struct {
	R15, R14, R13, R12, Bp, Bx, R11, R10, R9, R8      uint64
	Ax, Cx, Dx, Si, Di, OrigAx, Ip, Cs, Flags, Sp, Ss uint64
}

// Parm1 returns a probed C function's first argument, like libbpf's PT_REGS_PARM1.
func (r *PtRegs) Parm1() uint64 { return r.Di }

// Parm2 returns a probed C function's second argument, like PT_REGS_PARM2.
func (r *PtRegs) Parm2() uint64 { return r.Si }

// Parm3 returns a probed C function's third argument, like PT_REGS_PARM3.
func (r *PtRegs) Parm3() uint64 { return r.Dx }

// Parm4 returns a probed C function's fourth argument, like PT_REGS_PARM4.
func (r *PtRegs) Parm4() uint64 { return r.Cx }

// Parm5 returns a probed C function's fifth argument, like PT_REGS_PARM5.
func (r *PtRegs) Parm5() uint64 { return r.R8 }

// Ret returns a C function's return value in a kretprobe or uretprobe, like PT_REGS_RC.
func (r *PtRegs) Ret() uint64 { return r.Ax }

// Offsets in struct pt_regs of the registers holding a system call's arguments: RDI, RSI, RDX, R10 (the syscall
// instruction overwrites RCX), and R8.
const (
	syscallArg1Off = unsafe.Offsetof(PtRegs{}.Di)
	syscallArg2Off = unsafe.Offsetof(PtRegs{}.Si)
	syscallArg3Off = unsafe.Offsetof(PtRegs{}.Dx)
	syscallArg4Off = unsafe.Offsetof(PtRegs{}.R10)
	syscallArg5Off = unsafe.Offsetof(PtRegs{}.R8)
)

// SyscallParm1 returns a system call's first argument in a kprobe on its syscall function, like PT_REGS_PARM1_SYSCALL.
func (r *PtRegs) SyscallParm1() uint64 { return r.syscallArg(syscallArg1Off) }

// SyscallParm2 returns a system call's second argument, like PT_REGS_PARM2_SYSCALL.
func (r *PtRegs) SyscallParm2() uint64 { return r.syscallArg(syscallArg2Off) }

// SyscallParm3 returns a system call's third argument, like PT_REGS_PARM3_SYSCALL.
func (r *PtRegs) SyscallParm3() uint64 { return r.syscallArg(syscallArg3Off) }

// SyscallParm4 returns a system call's fourth argument, in R10, like PT_REGS_PARM4_SYSCALL.
func (r *PtRegs) SyscallParm4() uint64 { return r.syscallArg(syscallArg4Off) }

// SyscallParm5 returns a system call's fifth argument, like PT_REGS_PARM5_SYSCALL.
func (r *PtRegs) SyscallParm5() uint64 { return r.syscallArg(syscallArg5Off) }

// GoArg1 returns a probed Go function's first integer argument, which Go's register ABI passes in RAX.
func (r *PtRegs) GoArg1() uint64 { return r.Ax }

// GoArg2 returns a probed Go function's second integer argument, in RBX.
func (r *PtRegs) GoArg2() uint64 { return r.Bx }

// GoArg3 returns a probed Go function's third integer argument, in RCX.
func (r *PtRegs) GoArg3() uint64 { return r.Cx }

// GoArg4 returns a probed Go function's fourth integer argument, in RDI.
func (r *PtRegs) GoArg4() uint64 { return r.Di }

// GoArg5 returns a probed Go function's fifth integer argument, in RSI.
func (r *PtRegs) GoArg5() uint64 { return r.Si }

// GoResult returns a Go function's first integer result, in RAX, from a uprobe on one of its return instructions.
// Go functions cannot take uretprobes; see examples/uprobe.
func (r *PtRegs) GoResult() uint64 { return r.Ax }
