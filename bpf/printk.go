package bpf

import "unsafe"

// Printk writes to the kernel trace pipe, /sys/kernel/tracing/trace_pipe, like libbpf's bpf_printk with up to
// three arguments. format must be a string constant that ends in the NUL byte the kernel requires:
//
//	bpf.Printk("pid %d, ret %d\n\x00", pid, uint64(ret), 0)
func Printk(format string, arg1, arg2, arg3 uint64) int64 {
	data := unsafe.Pointer(unsafe.StringData(format)) //nolint:gosec // the kernel reads the format at this address
	size := uint32(len(format))                       //nolint:gosec // a format string is far shorter than 4 GiB
	return TracePrintk(data, size, arg1, arg2, arg3)
}
