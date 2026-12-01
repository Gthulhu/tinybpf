package transform

import (
	"io"
	"testing"
)

func TestBuildModuleStagesOrder(t *testing.T) {
	tests := []struct {
		idx  int
		name string
	}{
		{0, "module-rewrite"},
		{1, "ksym-exists"},
		{2, "callbacks"},
		{3, "struct-ops"},
		{4, "extract-programs"},
		{5, "force-inline"},
		{6, "replace-alloc"},
		{7, "rewrite-helpers"},
		{8, "core"},
		{9, "sections"},
		{10, "map-btf"},
		{11, "subprogram-types"},
		{12, "finalize"},
	}

	stages := buildModuleStages(Options{Stdout: io.Discard})

	if len(stages) != len(tests) {
		t.Fatalf("expected %d stages, got %d", len(tests), len(stages))
	}
	for _, tt := range tests {
		if stages[tt.idx].name != tt.name {
			t.Errorf("stage %d: expected %q, got %q", tt.idx, tt.name, stages[tt.idx].name)
		}
	}
}
