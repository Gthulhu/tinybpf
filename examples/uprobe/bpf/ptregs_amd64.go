// Compiled by TinyGo when building on or for amd64.

//go:build tinygo

package main

// ptRegs is struct pt_regs on x86-64, the context of a uprobe.
type ptRegs struct {
	R15, R14, R13, R12, Bp, Bx, R11, R10, R9, R8      uint64
	Ax, Cx, Dx, Si, Di, OrigAx, Ip, Cs, Flags, Sp, Ss uint64
}

// goArg1 returns a Go function's first integer argument, which Go's register ABI passes in RAX, not RDI as in C.
func (r *ptRegs) goArg1() uint64 { return r.Ax }

// goArg2 returns a Go function's second integer argument, which Go's register ABI passes in RBX.
func (r *ptRegs) goArg2() uint64 { return r.Bx }

// goResult returns a Go function's first integer result, in RAX, from a probe on one of its return instructions.
func (r *ptRegs) goResult() uint64 { return r.Ax }
