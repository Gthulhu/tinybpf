package pipeline

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"slices"
	"strings"
	"testing"
	"time"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/btf"

	"github.com/kyleseneker/tinybpf/diag"
)

func TestRunE2E(t *testing.T) {
	if runtime.GOOS != "linux" {
		t.Skip("BPF validation requires Linux")
	}
	for _, tool := range []string{"llvm-link", "opt", "llc"} {
		if _, err := exec.LookPath(tool); err != nil {
			t.Skipf("missing %s", tool)
		}
	}

	wd, _ := os.Getwd()

	tests := []struct {
		name      string
		fixture   string
		wantErr   bool
		wantStage diag.Stage
	}{
		{"smoke", "minimal.ll", false, ""},
		{"invalid IR", "invalid.ll", true, diag.StageLink},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			input := filepath.Join(wd, "..", "ir", "testdata", tt.fixture)
			if _, err := os.Stat(input); err != nil {
				t.Fatalf("missing test fixture: %v", err)
			}
			output := filepath.Join(t.TempDir(), "prog.o")
			artifacts, err := Run(context.Background(), Config{
				Inputs: []string{input}, Output: output, Timeout: 30 * time.Second,
			})
			if tt.wantErr {
				if err == nil {
					t.Fatal("expected error")
				}
				if tt.wantStage != "" && !diag.IsStage(err, tt.wantStage) {
					t.Fatalf("expected stage %v, got: %v", tt.wantStage, err)
				}
				return
			}
			if err != nil {
				t.Fatal(err)
			}
			if artifacts == nil {
				t.Fatal("expected artifacts")
			}
		})
	}
}

func TestRunCORERelocations(t *testing.T) {
	for _, tool := range []string{"llvm-link", "opt", "llc"} {
		if _, err := exec.LookPath(tool); err != nil {
			t.Skipf("missing %s", tool)
		}
	}
	wd, _ := os.Getwd()
	output := filepath.Join(t.TempDir(), "core.o")
	_, err := Run(context.Background(), Config{
		Inputs: []string{filepath.Join(wd, "..", "ir", "testdata", "tinygo_core.ll")},
		Output: output,
		Sections: map[string]string{
			"handle_exec": "tracepoint/sched/sched_process_exec",
			"handle_exit": "tracepoint/sched/sched_process_exit",
		},
		Timeout: 30 * time.Second,
	})
	if err != nil {
		t.Fatal(err)
	}
	spec, err := ebpf.LoadCollectionSpec(output)
	if err != nil {
		t.Fatal(err)
	}
	var relocs []string
	for _, prog := range spec.Programs {
		for i := range prog.Instructions {
			if rel := btf.CORERelocationMetadata(&prog.Instructions[i]); rel != nil {
				relocs = append(relocs, rel.String())
			}
		}
	}
	for _, want := range []string{
		`byte_off, Struct:"task_struct"[0:0]`,
		`byte_off, Struct:"task_struct"[0:1]`,
		`byte_off, Struct:"task_struct"[0:2]`,
		`byte_off, Struct:"trace_event_raw_sched_process_exec"[0:0]`,
	} {
		if !slices.ContainsFunc(relocs, func(r string) bool { return strings.Contains(r, want) }) {
			t.Errorf("missing CO-RE relocation %s; got %v", want, relocs)
		}
	}
	var task *btf.Struct
	if err := spec.Types.TypeByName("task_struct", &task); err != nil {
		t.Fatal(err)
	}
	var names []string
	for _, m := range task.Members {
		names = append(names, m.Name)
	}
	if strings.Join(names, ",") != "exit_code,tgid,real_parent" {
		t.Errorf("task_struct members = %v, want [exit_code tgid real_parent]", names)
	}
}
