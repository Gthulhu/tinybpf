//go:build !tinygo

package bpf

import (
	"errors"
	"testing"
)

func TestPrintk(t *testing.T) {
	tests := []struct {
		name   string
		format string
		args   [3]uint64
	}{
		{"no arguments", "hello\n\x00", [3]uint64{}},
		{"three arguments", "%d %d %d\n\x00", [3]uint64{1, 2, 3}},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			defer func() {
				if err, _ := recover().(error); !errors.Is(err, errNotBPF) {
					t.Errorf("panic = %v, want errNotBPF: Printk works only in BPF programs", err)
				}
			}()
			Printk(tt.format, tt.args[0], tt.args[1], tt.args[2])
		})
	}
}
