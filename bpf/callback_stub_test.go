//go:build !tinygo

package bpf

import (
	"errors"
	"testing"
	"unsafe"
)

func TestCallbackStub(t *testing.T) {
	defer func() {
		if err, _ := recover().(error); !errors.Is(err, errNotBPF) {
			t.Errorf("panic = %v, want errNotBPF", err)
		}
	}()
	Callback(func(uint64, unsafe.Pointer) int64 { return 0 })
}
