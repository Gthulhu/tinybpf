//go:build !tinygo

package bpf

import "unsafe"

// StructOps panics outside a BPF program; see structops.go.
func StructOps(unsafe.Pointer) { panic(errNotBPF) }
