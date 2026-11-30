package transform

import (
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestExpandNamedTypes(t *testing.T) {
	m, err := ir.Parse(`%main.bpfCoreSchedExtEntity = type { i32, i32, i64, i64 }
%main.bpfCoreTaskStruct = type { i32, %main.bpfCoreSchedExtEntity, [2 x %main.bpfCoreSchedExtEntity] }
`)
	if err != nil {
		t.Fatal(err)
	}
	var task []string
	for _, td := range m.TypeDefs {
		if td.Name == "%main.bpfCoreTaskStruct" {
			task = td.Fields
		}
	}
	fields := expandNamedTypes(task, m)
	if fields[1] != "{ i32, i32, i64, i64 }" || fields[2] != "[2 x { i32, i32, i64, i64 }]" {
		t.Fatalf("expanded fields = %q", fields)
	}
	offsets, err := alignedFieldOffsets(fields)
	if err != nil {
		t.Fatal(err)
	}
	if offsets[1] != 8 || offsets[2] != 32 {
		t.Errorf("offsets = %v, want [0 8 32]", offsets)
	}
}
