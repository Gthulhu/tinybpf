//go:build !tinygo

package bpf

// KsymExists panics outside a BPF program; see ksym.go.
func KsymExists[F any](F) bool { panic(errNotBPF) }
