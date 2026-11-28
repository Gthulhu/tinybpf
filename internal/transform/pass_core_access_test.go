package transform

import (
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestExtractDBG(t *testing.T) {
	tests := []struct {
		in, want string
	}{
		{", !dbg !10", "!dbg !10"},
		{", !dbg !42, !other !5", "!dbg !42"},
		{"no dbg here", ""},
		{"", ""},
		{"!dbg !0", "!dbg !0"},
	}
	for _, tt := range tests {
		if got := extractDBG(tt.in); got != tt.want {
			t.Errorf("extractDBG(%q) = %q, want %q", tt.in, got, tt.want)
		}
	}
}

func TestRewriteCoreGEPInst(t *testing.T) {
	tests := []struct {
		name      string
		inst      *ir.Instruction
		coreTypes map[string]bool
		wantOk    bool
		wantErr   string
	}{
		{
			name: "unparsed GEP on bpfCore type returns error",
			inst: &ir.Instruction{
				Kind: ir.InstOther,
				Raw:  "  %0 = getelementptr %main.bpfCoreTaskStruct, ptr %p, i32 0",
			},
			coreTypes: map[string]bool{"%main.bpfCoreTaskStruct": true},
			wantErr:   "does not match expected GEP pattern",
		},
		{
			name: "GEP with too few indices returns error",
			inst: &ir.Instruction{
				Kind: ir.InstGEP,
				GEP: &ir.GEPInst{
					BaseType: "%main.bpfCoreTaskStruct",
					Base:     "%p",
					Indices:  []string{"i32 0"},
				},
				Raw: "  %0 = getelementptr %main.bpfCoreTaskStruct, ptr %p, i32 0",
			},
			coreTypes: map[string]bool{"%main.bpfCoreTaskStruct": true},
			wantErr:   "too few indices",
		},
		{
			name: "non-bpfCore GEP is skipped",
			inst: &ir.Instruction{
				Kind: ir.InstGEP,
				GEP:  &ir.GEPInst{BaseType: "%main.otherType", Base: "%p", Indices: []string{"i32 0", "i32 1"}},
				Raw:  "  %0 = getelementptr %main.otherType, ptr %p, i32 0, i32 1",
			},
			coreTypes: map[string]bool{"%main.bpfCoreTaskStruct": true},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			fn := &ir.Function{Name: "f"}
			ok, err := rewriteCoreGEPInst(tt.inst, fn, nil, &coreAccessContext{coreTypes: tt.coreTypes})
			if tt.wantErr != "" {
				if err == nil {
					t.Fatal("expected error")
				}
				if !strings.Contains(err.Error(), tt.wantErr) {
					t.Errorf("error = %q, want substring %q", err, tt.wantErr)
				}
				return
			}
			if err != nil {
				t.Fatal(err)
			}
			if ok != tt.wantOk {
				t.Errorf("ok = %v, want %v", ok, tt.wantOk)
			}
		})
	}
}

func TestRewriteCoreAccessModule(t *testing.T) {
	tests := []struct {
		name   string
		src    string
		want   []string
		absent []string
	}{
		{
			name: "access through a type TinyGo merged with another of the same layout",
			src: `%"internal/task.pseudoAtomic[uint32]" = type { i32 }
%main.other = type { i64 }

define i32 @prog(ptr %ctx, ptr %o) !dbg !10 {
entry:
    #dbg_value(ptr %ctx, !11, !DIExpression(), !15)
    #dbg_value(ptr %o, !16, !DIExpression(), !15)
  %0 = getelementptr inbounds %"internal/task.pseudoAtomic[uint32]", ptr %ctx, i32 0, i32 0, !dbg !15
  %1 = load i32, ptr %0, align 4
  %2 = getelementptr inbounds %main.other, ptr %o, i32 0, i32 0, !dbg !15
  ret i32 %1
}

!10 = distinct !DISubprogram(name: "prog", spFlags: DISPFlagDefinition)
!11 = !DILocalVariable(name: "tp", scope: !10, type: !12)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreTraceEventRawSchedProcessExec", baseType: !14)
!14 = !DICompositeType(tag: DW_TAG_structure_type, size: 32, elements: !17)
!15 = !DILocation(line: 1, scope: !10)
!16 = !DILocalVariable(name: "o", scope: !10, type: !12)
!17 = !{!18}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "__data_loc_filename", baseType: !19, size: 32)
!19 = !DIBasicType(name: "uint32", size: 32, encoding: DW_ATE_unsigned)
`,
			want: []string{`%0 = call ptr @llvm.preserve.struct.access.index.p0.p0(ptr elementtype(%"internal/task.pseudoAtomic[uint32]") %ctx, i32 0, i32 0), !dbg !15, !llvm.preserve.access.index !14`},
			// %o's debug type names the bpfCore struct, but its IR type has a different layout.
			absent: []string{`ptr elementtype(%main.other)`},
		},
		{
			name: "access through a pointer loaded from a struct field",
			src: `%runtime._defer = type { i64, ptr }
%"internal/task.Stack" = type { ptr }

define i32 @prog(ptr %ctx) !dbg !10 {
entry:
    #dbg_value(ptr %ctx, !11, !DIExpression(), !15)
  %0 = getelementptr inbounds %runtime._defer, ptr %ctx, i32 0, i32 1, !dbg !15
  %1 = load ptr, ptr %0, align 8, !dbg !15
  %2 = getelementptr inbounds %"internal/task.Stack", ptr %1, i32 0, i32 0, !dbg !15
  %3 = load ptr, ptr %2, align 8, !dbg !15
  ret i32 0
}

!10 = distinct !DISubprogram(name: "prog", spFlags: DISPFlagDefinition)
!11 = !DILocalVariable(name: "args", scope: !10, type: !12)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.unlinkatArgs", baseType: !14)
!14 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, elements: !16)
!15 = !DILocation(line: 1, scope: !10)
!16 = !{!17, !18}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "Dfd", baseType: !19, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "Name", baseType: !20, size: 64, offset: 64)
!19 = !DIBasicType(name: "int64", size: 64, encoding: DW_ATE_signed)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreFilename", baseType: !22)
!22 = !DICompositeType(tag: DW_TAG_structure_type, size: 64, elements: !23)
!23 = !{!24}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "Name", baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!26 = !DIBasicType(name: "uint8", size: 8, encoding: DW_ATE_unsigned)
`,
			want: []string{
				`%2 = call ptr @llvm.preserve.struct.access.index.p0.p0(ptr elementtype(%"internal/task.Stack") %1, i32 0, i32 0), !dbg !15, !llvm.preserve.access.index !22`,
				// The context struct is not a bpfCore type, so the access to its field stays a GEP.
				`%0 = getelementptr inbounds %runtime._defer, ptr %ctx, i32 0, i32 1`,
			},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m, err := ir.Parse(tt.src)
			if err != nil {
				t.Fatal(err)
			}
			if err := rewriteCoreAccessModule(m); err != nil {
				t.Fatal(err)
			}
			out := ir.Serialize(m)
			for _, want := range tt.want {
				if !strings.Contains(out, want) {
					t.Errorf("missing %q in:\n%s", want, out)
				}
			}
			for _, absent := range tt.absent {
				if strings.Contains(out, absent) {
					t.Errorf("unexpected %q in:\n%s", absent, out)
				}
			}
		})
	}
}
