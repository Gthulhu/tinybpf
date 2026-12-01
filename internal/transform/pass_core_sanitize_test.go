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

func TestCoreEnumTypes(t *testing.T) {
	const src = `!1 = !DICompositeType(tag: DW_TAG_structure_type, name: "main.bpfCoreScxExitInfo", size: 64, elements: !2)
!2 = !{!3, !4}
!3 = !DIDerivedType(tag: DW_TAG_member, name: "Kind", baseType: !5, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_member, name: "ExitCode", baseType: !7, size: 32, offset: 32)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreScxExitKind", baseType: !6)
!6 = !DIBasicType(name: "int32", size: 32, encoding: DW_ATE_signed)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.exitCode", baseType: !6)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreTaskStruct", baseType: !9)
!9 = !DICompositeType(tag: DW_TAG_structure_type, size: 0, elements: !{})
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreFloaty", baseType: !11)
!11 = !DIBasicType(name: "float64", size: 64, encoding: DW_ATE_float)
`
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatal(err)
	}
	sanitizeCoreFieldNamesModule(m)
	out := ir.Serialize(m)
	for _, want := range []string{
		`!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "scx_exit_kind", baseType: !6, size: 32, elements: !{})`,
		`name: "kind"`,
		// Not bpfCore, a typedef of a struct, and not an integer: unchanged.
		`!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.exitCode", baseType: !6)`,
		`!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreTaskStruct", baseType: !9)`,
		`!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreFloaty", baseType: !11)`,
	} {
		if !strings.Contains(out, want) {
			t.Errorf("missing %s in:\n%s", want, out)
		}
	}
}
