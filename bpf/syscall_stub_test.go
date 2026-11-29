//go:build !tinygo

package bpf

import (
	"errors"
	"testing"
)

func TestSyscallParmStubs(t *testing.T) {
	var r PtRegs
	tests := []struct {
		name string
		call func() uint64
	}{
		{"SyscallParm1", r.SyscallParm1},
		{"SyscallParm2", r.SyscallParm2},
		{"SyscallParm3", r.SyscallParm3},
		{"SyscallParm4", r.SyscallParm4},
		{"SyscallParm5", r.SyscallParm5},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			defer func() {
				if err, _ := recover().(error); !errors.Is(err, errNotBPF) {
					t.Errorf("panic = %v, want errNotBPF", err)
				}
			}()
			tt.call()
		})
	}
}
