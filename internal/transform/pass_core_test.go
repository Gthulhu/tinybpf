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

func TestPreserveStructAccessCall(t *testing.T) {
	tests := []struct {
		name                          string
		base, elemType, gepIdx, diIdx string
		wantContains                  string
	}{
		{
			name:         "basic call",
			base:         "%0",
			elemType:     "%main.bpfCoreTaskStruct",
			gepIdx:       "0",
			diIdx:        "1",
			wantContains: "call ptr @llvm.preserve.struct.access.index.p0.p0(ptr elementtype(%main.bpfCoreTaskStruct) %0, i32 0, i32 1)",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got := preserveStructAccessCall(tt.base, tt.elemType, tt.gepIdx, tt.diIdx)
			if got != tt.wantContains {
				t.Errorf("got  %q\nwant %q", got, tt.wantContains)
			}
		})
	}
}

func TestSoleType(t *testing.T) {
	tests := []struct {
		name  string
		types map[string]fieldLayout
		want  string
	}{
		{
			name:  "single type",
			types: map[string]fieldLayout{"%main.bpfCoreTaskStruct": {Offsets: []int{0, 4}, MetaID: -1}},
			want:  "%main.bpfCoreTaskStruct",
		},
		{
			name: "multiple types",
			types: map[string]fieldLayout{
				"%main.bpfCoreTaskStruct": {Offsets: []int{0, 4}, MetaID: -1},
				"%main.bpfCoreFileStruct": {Offsets: []int{0, 8}, MetaID: -1},
			},
			want: "",
		},
		{
			name:  "empty",
			types: map[string]fieldLayout{},
			want:  "",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			ctx := &coreExistsContext{types: tt.types}
			if got := ctx.soleType(); got != tt.want {
				t.Errorf("soleType() = %q, want %q", got, tt.want)
			}
		})
	}
}

func TestResolveField(t *testing.T) {
	tests := []struct {
		name       string
		types      map[string]fieldLayout
		byteOffset int
		wantType   string
		wantIdx    int
	}{
		{
			name:       "found",
			types:      map[string]fieldLayout{"%main.bpfCoreA": {Offsets: []int{0, 4, 8}, MetaID: -1}},
			byteOffset: 4,
			wantType:   "%main.bpfCoreA",
			wantIdx:    1,
		},
		{
			name:       "not found",
			types:      map[string]fieldLayout{"%main.bpfCoreA": {Offsets: []int{0, 4, 8}, MetaID: -1}},
			byteOffset: 12,
			wantType:   "",
			wantIdx:    -1,
		},
		{
			name:       "empty",
			types:      map[string]fieldLayout{},
			byteOffset: 0,
			wantType:   "",
			wantIdx:    -1,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			ctx := &coreExistsContext{types: tt.types}
			gotType, gotIdx := ctx.resolveField(tt.byteOffset)
			if gotType != tt.wantType || gotIdx != tt.wantIdx {
				t.Errorf("resolveField(%d) = (%q, %d), want (%q, %d)",
					tt.byteOffset, gotType, gotIdx, tt.wantType, tt.wantIdx)
			}
		})
	}
}

func TestTypeNames(t *testing.T) {
	tests := []struct {
		name  string
		types map[string]fieldLayout
		want  string
	}{
		{
			name:  "empty",
			types: map[string]fieldLayout{},
			want:  "none",
		},
		{
			name:  "single",
			types: map[string]fieldLayout{"T": {Offsets: []int{0, 4}, MetaID: -1}},
			want:  "T[0 4]",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			ctx := &coreExistsContext{types: tt.types}
			if got := ctx.typeNames(); got != tt.want {
				t.Errorf("typeNames() = %q, want %q", got, tt.want)
			}
		})
	}
}

func TestFallbackTypeBody(t *testing.T) {
	tests := []struct {
		offsets []int
		want    string
	}{
		{[]int{0, 4, 8}, "[4 x i8], [4 x i8], [1 x i8]"},
		{[]int{0}, "[1 x i8]"},
	}
	for _, tt := range tests {
		if got := fallbackTypeBody(tt.offsets); got != tt.want {
			t.Errorf("fallbackTypeBody(%v) = %q, want %q", tt.offsets, got, tt.want)
		}
	}
}

func TestFallbackSegmentSize(t *testing.T) {
	offsets := []int{0, 4, 8}
	tests := []struct {
		idx  int
		want int
	}{
		{0, 4},
		{1, 4},
		{2, 1},
	}
	for _, tt := range tests {
		if got := fallbackSegmentSize(offsets, tt.idx); got != tt.want {
			t.Errorf("fallbackSegmentSize(%v, %d) = %d, want %d", offsets, tt.idx, got, tt.want)
		}
	}
}

func TestFallbackTotalSize(t *testing.T) {
	tests := []struct {
		offsets []int
		want    int
	}{
		{[]int{0, 4, 8}, 9},
		{[]int{0}, 1},
		{[]int{0, 4}, 5},
	}
	for _, tt := range tests {
		if got := fallbackTotalSize(tt.offsets); got != tt.want {
			t.Errorf("fallbackTotalSize(%v) = %d, want %d", tt.offsets, got, tt.want)
		}
	}
}

func TestIRTypeSize(t *testing.T) {
	tests := []struct {
		in      string
		want    int
		wantErr bool
	}{
		{"i8", 1, false},
		{"i16", 2, false},
		{"i32", 4, false},
		{"i64", 8, false},
		{"ptr", 8, false},
		{"[16 x i8]", 16, false},
		{"[4 x i32]", 16, false},
		{"float", 0, true},
		{"[bad]", 0, true},
		{"[4 x float]", 0, true},
		{"[abc x i8]", 0, true},
	}
	for _, tt := range tests {
		got, err := irTypeSize(tt.in)
		if (err != nil) != tt.wantErr {
			t.Errorf("irTypeSize(%q) error = %v, wantErr %v", tt.in, err, tt.wantErr)
			continue
		}
		if got != tt.want {
			t.Errorf("irTypeSize(%q) = %d, want %d", tt.in, got, tt.want)
		}
	}
}

func TestIRTypeAlign(t *testing.T) {
	tests := []struct {
		name string
		typ  string
		want int
	}{
		{"i8", "i8", 1},
		{"i16", "i16", 2},
		{"i32", "i32", 4},
		{"i64", "i64", 8},
		{"ptr", "ptr", 8},
		{"array of i32", "[4 x i32]", 4},
		{"array of i8", "[16 x i8]", 1},
		{"unknown type", "float", 1},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := irTypeAlign(tt.typ); got != tt.want {
				t.Errorf("irTypeAlign(%q) = %d, want %d", tt.typ, got, tt.want)
			}
		})
	}
}

func TestAlignedFieldOffsets(t *testing.T) {
	tests := []struct {
		name    string
		fields  []string
		want    []int
		wantErr bool
	}{
		{
			name:   "uniform i32 no padding",
			fields: []string{"i32", "i32", "i32"},
			want:   []int{0, 4, 8},
		},
		{
			name:   "i8 then i64 needs padding",
			fields: []string{"i8", "i64"},
			want:   []int{0, 8},
		},
		{
			name:   "i32 then i64 needs padding",
			fields: []string{"i32", "i64"},
			want:   []int{0, 8},
		},
		{
			name:   "i64 then i8 no padding",
			fields: []string{"i64", "i8"},
			want:   []int{0, 8},
		},
		{
			name:   "i8 i16 i32 i64 mixed alignment",
			fields: []string{"i8", "i16", "i32", "i64"},
			want:   []int{0, 2, 4, 8},
		},
		{
			name:   "single field",
			fields: []string{"i32"},
			want:   []int{0},
		},
		{
			name:    "unsupported type",
			fields:  []string{"i8", "x86_fp80"},
			wantErr: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got, err := alignedFieldOffsets(tt.fields)
			if tt.wantErr {
				if err == nil {
					t.Fatal("expected error")
				}
				return
			}
			if err != nil {
				t.Fatalf("unexpected error: %v", err)
			}
			if len(got) != len(tt.want) {
				t.Fatalf("alignedFieldOffsets(%v) = %v, want %v", tt.fields, got, tt.want)
			}
			for i := range got {
				if got[i] != tt.want[i] {
					t.Errorf("alignedFieldOffsets(%v)[%d] = %d, want %d", tt.fields, got, got[i], tt.want[i])
				}
			}
		})
	}
}

func TestFieldIndexFromOffset(t *testing.T) {
	offsets := []int{0, 4, 8}
	tests := []struct {
		offset int
		want   int
	}{
		{0, 0},
		{4, 1},
		{8, 2},
		{12, -1},
	}
	for _, tt := range tests {
		if got := fieldIndexFromOffset(offsets, tt.offset); got != tt.want {
			t.Errorf("fieldIndexFromOffset(%v, %d) = %d, want %d", offsets, tt.offset, got, tt.want)
		}
	}
}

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

func TestCorePassModule(t *testing.T) {
	tests := []struct {
		name    string
		module  *ir.Module
		wantErr bool
	}{
		{
			name:    "empty module succeeds",
			module:  &ir.Module{},
			wantErr: false,
		},
		{
			name: "unparsed bpfCore GEP propagates error",
			module: func() *ir.Module {
				fn := &ir.Function{
					Name: "f",
					BodyRaw: []string{
						"entry:",
						"  %0 = getelementptr %main.bpfCoreTaskStruct, ptr %p, i32 0",
					},
				}
				return &ir.Module{
					TypeDefs:  []*ir.TypeDef{{Name: "%main.bpfCoreTaskStruct", Fields: []string{"i32", "i64"}}},
					Functions: []*ir.Function{fn},
					Entries:   []ir.TopLevelEntry{{Kind: ir.TopFunction, Function: fn, Raw: "define i32 @f() {"}},
				}
			}(),
			wantErr: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			err := corePassModule(tt.module)
			if (err != nil) != tt.wantErr {
				t.Fatalf("corePassModule() error = %v, wantErr %v", err, tt.wantErr)
			}
		})
	}
}

func TestAddCoreExistsIntrinsics(t *testing.T) {
	tests := []struct {
		name      string
		field     bool
		typ       bool
		access    bool
		wantDecls int
	}{
		{"none needed", false, false, false, 0},
		{"field only", true, false, false, 1},
		{"type only", false, true, false, 1},
		{"all three", true, true, true, 3},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: []ir.TopLevelEntry{{Kind: ir.TopFunction}}}
			addCoreExistsIntrinsics(m, tt.field, tt.typ, tt.access)
			if len(m.Declares) != tt.wantDecls {
				t.Errorf("declares = %d, want %d", len(m.Declares), tt.wantDecls)
			}
		})
	}
}

func TestResolveMetaRefsFromAST(t *testing.T) {
	tests := []struct {
		name        string
		elementsRef string
		metaByID    map[int]*ir.MetadataNode
		wantLen     int
	}{
		{
			name:        "bad ref",
			elementsRef: "not_a_ref",
			wantLen:     0,
		},
		{
			name:        "missing node",
			elementsRef: "!99",
			metaByID:    map[int]*ir.MetadataNode{},
			wantLen:     0,
		},
		{
			name:        "empty tuple",
			elementsRef: "!0",
			metaByID:    map[int]*ir.MetadataNode{0: {ID: 0, Tuple: nil}},
			wantLen:     0,
		},
		{
			name:        "direct refs",
			elementsRef: "!0",
			metaByID: map[int]*ir.MetadataNode{
				0: {ID: 0, Tuple: []string{"!1", "!2"}},
				1: {ID: 1, Kind: "DIDerivedType"},
				2: {ID: 2, Kind: "DIDerivedType"},
			},
			wantLen: 2,
		},
		{
			name:        "nested tuple",
			elementsRef: "!0",
			metaByID: map[int]*ir.MetadataNode{
				0: {ID: 0, Tuple: []string{"!1"}},
				1: {ID: 1, Kind: "", Tuple: []string{"!2", "!3"}},
				2: {ID: 2, Kind: "DIDerivedType"},
				3: {ID: 3, Kind: "DIDerivedType"},
			},
			wantLen: 2,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got := resolveMetaRefsFromAST(tt.elementsRef, tt.metaByID)
			if len(got) != tt.wantLen {
				t.Errorf("resolveMetaRefsFromAST() returned %d refs, want %d: %v", len(got), tt.wantLen, got)
			}
		})
	}
}

func TestFindMaxMetaIDFromModule(t *testing.T) {
	tests := []struct {
		name  string
		nodes []*ir.MetadataNode
		extra []ir.TopLevelEntry
		want  int
	}{
		{
			name:  "from nodes",
			nodes: []*ir.MetadataNode{{ID: 3}, {ID: 7}, {ID: 1}},
			want:  7,
		},
		{
			name:  "from entries",
			extra: []ir.TopLevelEntry{{Kind: ir.TopMetadata, Raw: "!42 = !{}"}},
			want:  42,
		},
		{
			name: "empty",
			want: -1,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{MetadataNodes: tt.nodes, Entries: tt.extra}
			if got := findMaxMetaIDFromModule(m); got != tt.want {
				t.Errorf("findMaxMetaIDFromModule() = %d, want %d", got, tt.want)
			}
		})
	}
}

func TestAppendMetaEntryToModule(t *testing.T) {
	tests := []struct {
		name    string
		raw     string
		wantLen int
		wantRaw string
	}{
		{
			name:    "appends single metadata entry",
			raw:     "!0 = !{}",
			wantLen: 1,
			wantRaw: "!0 = !{}",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{}
			appendMetaEntryToModule(m, tt.raw)
			if len(m.Entries) != tt.wantLen || m.Entries[0].Raw != tt.wantRaw {
				t.Errorf("unexpected entries: %v", m.Entries)
			}
		})
	}
}

func TestStripCoreExistsDeclsFromModule(t *testing.T) {
	tests := []struct {
		name        string
		declNames   []string
		wantRemoved []bool
	}{
		{
			name:        "strips core exists decls but keeps others",
			declNames:   []string{"main.bpfCoreFieldExists", "main.bpfCoreTypeExists", "main.bpfGetCurrentPidTgid"},
			wantRemoved: []bool{true, true, false},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			var entries []ir.TopLevelEntry
			for _, name := range tt.declNames {
				entries = append(entries, ir.TopLevelEntry{
					Kind:    ir.TopDeclare,
					Declare: &ir.Declare{Name: name},
				})
			}
			m := &ir.Module{Entries: entries}
			stripCoreExistsDeclsFromModule(m)
			for i, want := range tt.wantRemoved {
				if m.Entries[i].Removed != want {
					t.Errorf("%s: Removed = %v, want %v", tt.declNames[i], m.Entries[i].Removed, want)
				}
			}
		})
	}
}

func TestAddIntrinsicDeclToModule(t *testing.T) {
	t.Run("adds new decl", func(t *testing.T) {
		m := &ir.Module{
			Entries: []ir.TopLevelEntry{
				{Kind: ir.TopFunction},
			},
		}
		addIntrinsicDeclToModule(m, "llvm.bpf.preserve.field.info", fieldInfoIntrinsicDecl)
		if len(m.Declares) != 1 {
			t.Fatalf("expected 1 declare, got %d", len(m.Declares))
		}
		if m.Declares[0].Name != "llvm.bpf.preserve.field.info" {
			t.Errorf("name = %q", m.Declares[0].Name)
		}
	})

	t.Run("skips when already exists in declares", func(t *testing.T) {
		existing := &ir.Declare{Name: "llvm.bpf.preserve.field.info"}
		m := &ir.Module{Declares: []*ir.Declare{existing}}
		addIntrinsicDeclToModule(m, "llvm.bpf.preserve.field.info", fieldInfoIntrinsicDecl)
		if len(m.Declares) != 1 {
			t.Errorf("expected 1 declare (no dup), got %d", len(m.Declares))
		}
	})

	t.Run("skips when already exists in entries", func(t *testing.T) {
		m := &ir.Module{
			Entries: []ir.TopLevelEntry{
				{Kind: ir.TopDeclare, Raw: fieldInfoIntrinsicDecl},
			},
		}
		addIntrinsicDeclToModule(m, "llvm.bpf.preserve.field.info", fieldInfoIntrinsicDecl)
		if len(m.Declares) != 0 {
			t.Errorf("expected 0 new declares, got %d", len(m.Declares))
		}
	})

	t.Run("appends when no func entry", func(t *testing.T) {
		m := &ir.Module{
			Entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal},
			},
		}
		addIntrinsicDeclToModule(m, "llvm.bpf.preserve.field.info", fieldInfoIntrinsicDecl)
		if len(m.Entries) != 2 {
			t.Fatalf("expected 2 entries, got %d", len(m.Entries))
		}
		if m.Entries[1].Kind != ir.TopDeclare {
			t.Error("expected last entry to be declare")
		}
	})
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

func TestRewriteCoreExistsInFunc(t *testing.T) {
	tests := []struct {
		name     string
		bodyRaw  []string
		wantErrs int
	}{
		{
			name: "unparsed bpfCore Exists call produces error",
			bodyRaw: []string{
				"entry:",
				"  call void @main.bpfCoreFieldExists(badargs)",
			},
			wantErrs: 1,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			fn := &ir.Function{Name: "f", BodyRaw: tt.bodyRaw}
			ir.EnsureBlocks(fn)
			ctx := &coreExistsContext{types: map[string]fieldLayout{}, fallbackIdx: map[int]int{}}
			var errs []error
			rewriteCoreExistsInFunc(fn, ctx, &errs)
			if len(errs) != tt.wantErrs {
				t.Errorf("got %d errors, want %d", len(errs), tt.wantErrs)
			}
		})
	}
}

const coreTypedefIR = `%main.bpfCoreTaskStruct = type { i32, i32, ptr }
!1 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreTaskStruct", baseType: !2)
!2 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !3)
!3 = !{!4, !5, !6}
!4 = !DIDerivedType(tag: DW_TAG_member, name: "Pid", baseType: !9, size: 32, align: 32)
!5 = !DIDerivedType(tag: DW_TAG_member, name: "Tgid", baseType: !9, size: 32, align: 32, offset: 32)
!6 = !DIDerivedType(tag: DW_TAG_member, name: "RealParent", baseType: !9, size: 64, align: 64, offset: 64)
!7 = !DICompositeType(tag: DW_TAG_structure_type, name: "main.otherStruct", elements: !8)
!8 = !{}
!9 = !DIBasicType(name: "int32", size: 32, encoding: DW_ATE_signed)
`

func TestFindCoreTypeMetaFromAST(t *testing.T) {
	m, err := ir.Parse(coreTypedefIR)
	if err != nil {
		t.Fatal(err)
	}
	meta := findCoreTypeMetaFromAST(m)
	if got := meta["%main.bpfCoreTaskStruct"]; got != 2 {
		t.Fatalf("struct DI for bpfCoreTaskStruct = !%d, want !2 (the typedef's base)", got)
	}
	if !strings.Contains(ir.Serialize(m), `!2 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !3, name: "main.bpfCoreTaskStruct")`) {
		t.Errorf("anonymous struct not named from its typedef:\n%s", ir.Serialize(m))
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

func TestCoreAccessThroughMergedType(t *testing.T) {
	src := `%"internal/task.pseudoAtomic[uint32]" = type { i32 }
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
`
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatal(err)
	}
	if err := rewriteCoreAccessModule(m); err != nil {
		t.Fatal(err)
	}
	out := ir.Serialize(m)
	want := `%0 = call ptr @llvm.preserve.struct.access.index.p0.p0(ptr elementtype(%"internal/task.pseudoAtomic[uint32]") %ctx, i32 0, i32 0), !dbg !15, !llvm.preserve.access.index !14`
	if !strings.Contains(out, want) {
		t.Errorf("merged-type access not relocated; want\n%s\nin:\n%s", want, out)
	}
	if !strings.Contains(out, `%2 = getelementptr inbounds %main.other, ptr %o, i32 0, i32 0`) {
		t.Errorf("access with a different layout was rewritten:\n%s", out)
	}
}

func TestCoreAccessThroughFieldLoad(t *testing.T) {
	src := `%runtime._defer = type { i64, ptr }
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
`
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatal(err)
	}
	if err := rewriteCoreAccessModule(m); err != nil {
		t.Fatal(err)
	}
	out := ir.Serialize(m)
	want := `%2 = call ptr @llvm.preserve.struct.access.index.p0.p0(ptr elementtype(%"internal/task.Stack") %1, i32 0, i32 0), !dbg !15, !llvm.preserve.access.index !22`
	if !strings.Contains(out, want) {
		t.Errorf("access through a pointer loaded from a field not relocated; want\n%s\nin:\n%s", want, out)
	}
	if !strings.Contains(out, `%0 = getelementptr inbounds %runtime._defer, ptr %ctx, i32 0, i32 1`) {
		t.Errorf("access to a non-bpfCore struct was rewritten:\n%s", out)
	}
}
