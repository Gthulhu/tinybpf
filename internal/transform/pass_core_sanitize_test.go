package transform

import (
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestCamelToSnake(t *testing.T) {
	tests := []struct {
		in, want string
	}{
		{"TaskStruct", "task_struct"},
		{"Pid", "pid"},
		{"LoginUid", "login_uid"},
		{"CredStruct", "cred_struct"},
		{"pid", "pid"},
		{"A", "a"},
		{"ABCDef", "abc_def"},
		{"PID", "pid"},
		{"RealParentPID", "real_parent_pid"},
		{"LoginUID", "login_uid"},
		{"BpfTaskFromPID", "bpf_task_from_pid"},
		{"SkcV6Daddr", "skc_v6_daddr"},
		{"__data_loc_filename", "__data_loc_filename"},
		{"Exit_Code", "exit_code"},
		{"Bpf_x_y", "bpf_x_y"},
	}
	for _, tt := range tests {
		if got := camelToSnake(tt.in); got != tt.want {
			t.Errorf("camelToSnake(%q) = %q, want %q", tt.in, got, tt.want)
		}
	}
}

func TestSanitizeCoreFieldNamesModule(t *testing.T) {
	m, err := ir.Parse(coreTypedefIR)
	if err != nil {
		t.Fatal(err)
	}
	findCoreTypeMetaFromAST(m)
	sanitizeCoreFieldNamesModule(m)
	out := ir.Serialize(m)
	for _, want := range []string{`name: "task_struct"`, `name: "pid"`, `name: "tgid"`, `name: "real_parent"`, `name: "main.otherStruct"`} {
		if !strings.Contains(out, want) {
			t.Errorf("missing %s in:\n%s", want, out)
		}
	}
}
