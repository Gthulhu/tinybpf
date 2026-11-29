//go:build tinygo

package bpf

import "unsafe"

// StructOps declares the variable ops points to as a struct_ops map, the Go counterpart of C's
// SEC(".struct_ops.link"): call it in the program's main function with the variable's address. tinybpf places the
// variable in the .struct_ops.link section and removes the call. The variable's type must be a bpfCore struct named
// after the kernel's, such as bpfCoreSchedExtOps for struct sched_ext_ops.
func StructOps(ops unsafe.Pointer)
