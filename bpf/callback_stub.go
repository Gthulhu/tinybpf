//go:build !tinygo

package bpf

import "unsafe"

// Callback panics outside a BPF program; see callback.go.
func Callback[F any](F) unsafe.Pointer { panic(errNotBPF) }
