// Compiled by TinyGo when building on or for arm64.

//go:build tinygo

package main

// ptRegs is the start of struct pt_regs on arm64 (struct user_pt_regs), the context of a uprobe.
type ptRegs struct {
	Regs   [31]uint64
	Sp     uint64
	Pc     uint64
	Pstate uint64
}

// goArg1 returns a Go function's first integer argument, which Go's register ABI passes in X0, as C does.
func (r *ptRegs) goArg1() uint64 { return r.Regs[0] }

// goArg2 returns a Go function's second integer argument, which Go's register ABI passes in X1.
func (r *ptRegs) goArg2() uint64 { return r.Regs[1] }

// goResult returns a Go function's first integer result, in X0, from a probe on one of its return instructions.
func (r *ptRegs) goResult() uint64 { return r.Regs[0] }
