//go:build !tinygo

package bpf

import "errors"

// errNotBPF is the panic value of a helper called outside a BPF program.
var errNotBPF = errors.New("bpf: helpers run only in BPF programs built by tinybpf")
