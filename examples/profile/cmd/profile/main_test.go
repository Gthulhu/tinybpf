package main

import (
	"slices"
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/examples/profile/internal/symbolize"
)

func TestPrintStack(t *testing.T) {
	tests := []struct {
		name       string
		stack      []uint64
		syms       map[uint64]symbolize.Symbol // by the address resolved
		wantLooked []uint64
		want       string
	}{
		{
			name:       "return addresses resolve at the call",
			stack:      []uint64{0x1010, 0x1020},
			syms:       map[uint64]symbolize.Symbol{0x1010: {Name: "f", Addr: 0x1000}, 0x101f: {Name: "f", Addr: 0x1000}},
			wantLooked: []uint64{0x1010, 0x101f},
			want:       "0000000000001010: f @ 0x1000+0x10\n0000000000001020: f @ 0x1000+0x20\n",
		},
		{
			name:       "unresolved frame",
			stack:      []uint64{0x2000},
			wantLooked: []uint64{0x2000},
			want:       "0000000000002000: <no-symbol>\n",
		},
		{
			name:  "source line and inlined functions",
			stack: []uint64{0x1010},
			syms: map[uint64]symbolize.Symbol{0x1010: {
				Name: "main.f", Addr: 0x1000, File: "f.go", Line: 3,
				Inlined: []symbolize.Inlined{{Name: "main.g", File: "g.go", Line: 9}},
			}},
			wantLooked: []uint64{0x1010},
			want:       "0000000000001010: main.f @ 0x1000+0x10 f.go:3\n                  main.g @ g.go:9 [inlined]\n",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			var looked []uint64
			resolve := func(addr uint64) (symbolize.Symbol, bool) {
				looked = append(looked, addr)
				s, ok := tt.syms[addr]
				return s, ok
			}
			var out strings.Builder
			printStack(&out, tt.stack, resolve)
			if !slices.Equal(looked, tt.wantLooked) {
				t.Errorf("resolved %#x, want %#x", looked, tt.wantLooked)
			}
			if out.String() != tt.want {
				t.Errorf("output %q, want %q", out.String(), tt.want)
			}
		})
	}
}
