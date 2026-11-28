// Compiled by TinyGo when building on or for arm64, like libbpf's __TARGET_ARCH_arm64.

//go:build tinygo

package main

// ptRegs is the start of struct pt_regs on arm64 (struct user_pt_regs), the context of a kprobe.
type ptRegs struct {
	Regs   [31]uint64
	Sp     uint64
	Pc     uint64
	Pstate uint64
}

// parm2 returns the probed function's second argument, like PT_REGS_PARM2.
func (r *ptRegs) parm2() uint64 { return r.Regs[1] }

// rc returns the probed function's return value, like PT_REGS_RC.
func (r *ptRegs) rc() uint64 { return r.Regs[0] }
