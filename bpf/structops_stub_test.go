//go:build !tinygo

package bpf

import (
	"errors"
	"testing"
)

func TestStructOpsStub(t *testing.T) {
	tests := []struct {
		name string
		call func()
	}{
		{"StructOps", func() { StructOps(nil) }},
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
