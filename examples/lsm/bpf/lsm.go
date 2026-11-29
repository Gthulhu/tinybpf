// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2020, Andrii Nakryiko

// Compiled by TinyGo; see lsm_stub.go for the standard-Go IDE placeholder.
//
// A port of lsm from libbpf-bootstrap (see LICENSE in this directory): a BPF
// LSM program on the bpf hook denies every bpf() system call while attached.

//go:build tinygo

package main

import (
	"unsafe"

	"github.com/kyleseneker/tinybpf/bpf"
)

const (
	ePerm    = 1    // EPERM
	maxErrno = 4095 // MAX_ERRNO
)

// bpfHookArgs is the context of the bpf hook before Linux 6.15: its arguments, then the verdict of the programs
// before this one on the hook.
type bpfHookArgs struct {
	Cmd  int64
	Attr unsafe.Pointer
	Size uint64
	Ret  int64
}

// bpfHookArgsKernel is the context of the bpf hook since Linux 6.15, which added the kernel argument.
type bpfHookArgsKernel struct {
	Cmd    int64
	Attr   unsafe.Pointer
	Size   uint64
	Kernel uint64
	Ret    int64
}

// lsm_bpf denies bpf() on kernels before 6.15.
//
//export lsm_bpf
func lsm_bpf(ctx unsafe.Pointer) int32 { //nolint:revive
	return deny(int32((*bpfHookArgs)(ctx).Ret))
}

// lsm_bpf_kernel denies bpf() on kernels since 6.15.
//
//export lsm_bpf_kernel
func lsm_bpf_kernel(ctx unsafe.Pointer) int32 { //nolint:revive
	return deny(int32((*bpfHookArgsKernel)(ctx).Ret))
}

// deny denies the bpf() call, unless a program before this one on the hook already returned an error, which it
// keeps. The verifier requires an LSM program to return 0 or an errno, so the earlier verdict is kept only within
// that range.
func deny(ret int32) int32 {
	if ret < 0 && ret >= -maxErrno {
		return ret
	}
	bpf.Printk("LSM: block bpf() worked\x00", 0, 0, 0)
	return -ePerm
}

func main() {}
