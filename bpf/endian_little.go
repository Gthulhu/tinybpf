//go:build 386 || amd64 || arm || arm64 || loong64 || mips64le || mipsle || ppc64le || riscv64 || wasm

package bpf

import "math/bits"

// Htons converts a 16-bit value from host to network byte order, like libbpf's bpf_htons.
func Htons(x uint16) uint16 { return bits.ReverseBytes16(x) }

// Htonl converts a 32-bit value from host to network byte order, like libbpf's bpf_htonl.
func Htonl(x uint32) uint32 { return bits.ReverseBytes32(x) }
