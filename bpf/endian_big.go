//go:build mips || mips64 || ppc64 || s390x

package bpf

// Htons converts a 16-bit value from host to network byte order, like libbpf's bpf_htons.
func Htons(x uint16) uint16 { return x }

// Htonl converts a 32-bit value from host to network byte order, like libbpf's bpf_htonl.
func Htonl(x uint32) uint32 { return x }
