//go:build !tinygo

package bpf

import (
	"errors"
	"testing"
)

func TestKsymExistsStub(t *testing.T) {
	defer func() {
		if err, _ := recover().(error); !errors.Is(err, errNotBPF) {
			t.Errorf("panic = %v, want errNotBPF", err)
		}
	}()
	KsymExists(func() uint64 { return 0 })
}
