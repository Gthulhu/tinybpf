package bpf

// Ntohs converts a 16-bit value from network to host byte order, like libbpf's bpf_ntohs.
func Ntohs(x uint16) uint16 { return Htons(x) }

// Ntohl converts a 32-bit value from network to host byte order, like libbpf's bpf_ntohl.
func Ntohl(x uint32) uint32 { return Htonl(x) }
