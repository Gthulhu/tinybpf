// Compiled by TinyGo when building on or for amd64, like libbpf's __TARGET_ARCH_x86.

//go:build tinygo

package main

// ptRegs is struct pt_regs on x86-64, the context of a kprobe.
type ptRegs struct {
	R15, R14, R13, R12, Bp, Bx, R11, R10, R9, R8      uint64
	Ax, Cx, Dx, Si, Di, OrigAx, Ip, Cs, Flags, Sp, Ss uint64
}

// parm2 returns the probed function's second argument, like PT_REGS_PARM2.
func (r *ptRegs) parm2() uint64 { return r.Si }

// rc returns the probed function's return value, like PT_REGS_RC.
func (r *ptRegs) rc() uint64 { return r.Ax }
