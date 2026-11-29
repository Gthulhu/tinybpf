package transform

import (
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// structOpsIR is TinyGo's output for a sched_ext_ops variable that main declares with bpf.StructOps, with the
// variable's type and the call's argument filled in by each test.
const structOpsIR = `%main.bpfCoreSchedExtOps = type { [128 x i8] }

@main.minimalSched = internal global %main.bpfCoreSchedExtOps { [128 x i8] c"minimal" }, align 1, !dbg !0
@main.count = internal global i64 0, align 8

declare void @"github.com/kyleseneker/tinybpf/bpf.StructOps"(ptr, ptr)

define internal void @main.main(ptr %context) {
entry:
  call void @"github.com/kyleseneker/tinybpf/bpf.StructOps"(ARG, ptr undef)
  ret void
}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "main.minimalSched", linkageName: "main.minimalSched", scope: !9, file: !9, type: TYPE, isLocal: false, isDefinition: true)
!2 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreSchedExtOps", baseType: !3)
!3 = !DICompositeType(tag: DW_TAG_structure_type, name: "main.bpfCoreSchedExtOps", size: 1024, elements: !{})
!4 = !DIBasicType(name: "uint64", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIFile(filename: "x.go", directory: "/")
`

func TestStructOpsModule(t *testing.T) {
	tests := []struct {
		name        string
		arg         string
		typ         string
		wantSection string
		wantVarType string
		wantErr     string
	}{
		{
			name:        "typedef of a struct",
			arg:         "ptr @main.minimalSched",
			typ:         "!2",
			wantSection: structOpsSection,
			wantVarType: "!3",
		},
		{
			name:        "struct",
			arg:         "ptr @main.minimalSched",
			typ:         "!3",
			wantSection: structOpsSection,
			wantVarType: "!3",
		},
		{
			name:    "not a package-level variable",
			arg:     "ptr %context",
			typ:     "!2",
			wantErr: "takes the address of a package-level variable",
		},
		{
			name:    "not a struct",
			arg:     "ptr @main.minimalSched",
			typ:     "!4",
			wantErr: "its type is not a struct",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			src := strings.NewReplacer("ARG", tt.arg, "TYPE", tt.typ).Replace(structOpsIR)
			m, err := ir.Parse(src)
			if err != nil {
				t.Fatal(err)
			}
			err = structOpsModule(m)
			if tt.wantErr != "" {
				if err == nil || !strings.Contains(err.Error(), tt.wantErr) {
					t.Fatalf("err = %v, want it to contain %q", err, tt.wantErr)
				}
				return
			}
			if err != nil {
				t.Fatal(err)
			}
			var ops, count *ir.Global
			for _, g := range m.Globals {
				switch g.Name {
				case "main.minimalSched":
					ops = g
				case "main.count":
					count = g
				}
			}
			if ops.Section != tt.wantSection {
				t.Errorf("section = %q, want %q", ops.Section, tt.wantSection)
			}
			if count.Section != "" {
				t.Errorf("an undeclared variable got section %q", count.Section)
			}
			if !hasStructOps(m) {
				t.Error("hasStructOps = false, want true")
			}
			out := ir.Serialize(m)
			if strings.Contains(out, "call void @\"github.com/kyleseneker/tinybpf/bpf.StructOps\"") {
				t.Errorf("the bpf.StructOps call remains:\n%s", out)
			}
			if !strings.Contains(out, "type: "+tt.wantVarType+",") {
				t.Errorf("variable type is not %s:\n%s", tt.wantVarType, out)
			}
		})
	}
}

func TestHasStructOps(t *testing.T) {
	tests := []struct {
		name    string
		globals []*ir.Global
		want    bool
	}{
		{"struct_ops variable", []*ir.Global{{Name: "a", Section: ".data"}, {Name: "ops", Section: structOpsSection}}, true},
		{"data only", []*ir.Global{{Name: "a", Section: ".data"}}, false},
		{"none", nil, false},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := hasStructOps(&ir.Module{Globals: tt.globals}); got != tt.want {
				t.Errorf("hasStructOps() = %v, want %v", got, tt.want)
			}
		})
	}
}
