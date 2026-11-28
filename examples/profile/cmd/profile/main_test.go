package main

import (
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/examples/profile/internal/symbolize"
)

func TestPrintStackResolvesReturnAddressesAtTheCall(t *testing.T) {
	var looked []uint64
	resolve := func(addr uint64) (symbolize.Symbol, bool) {
		looked = append(looked, addr)
		return symbolize.Symbol{Name: "f", Addr: 0x1000}, true
	}
	var out strings.Builder
	printStack(&out, []uint64{0x1010, 0x1020}, resolve)
	if len(looked) != 2 || looked[0] != 0x1010 || looked[1] != 0x101f {
		t.Errorf("resolved %#x, want the first frame as is and the return address minus one", looked)
	}
	if want := "0000000000001020: f @ 0x1000+0x20\n"; !strings.Contains(out.String(), want) {
		t.Errorf("output %q missing %q", out.String(), want)
	}
}
