//go:build tinygo

package bpf

// KsymExists reports whether the kernel the program is loaded into has kfunc, a function declared without a body
// whose name is bpfKfunc and the kfunc's name, as C's bpf_ksym_exists does. tinybpf declares kfunc a weak extern,
// C's __weak, so that the program loads on a kernel without it: the loader resolves the check to false there, and
// the verifier removes the code it guards, which may call kfunc.
//
//	if bpf.KsymExists(bpfKfuncScxBpfNow) {
//		now = bpfKfuncScxBpfNow()
//	}
func KsymExists[F any](kfunc F) bool { return ksymExists() }

// ksymExists has no body: tinybpf replaces each KsymExists call, so a program that still calls it fails to build.
func ksymExists() bool
