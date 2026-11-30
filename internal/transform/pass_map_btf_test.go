package transform

import (
	"errors"
	"regexp"
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestParseI32Initializer(t *testing.T) {
	tests := []struct {
		name    string
		input   string
		wantLen int
		wantNil bool
	}{
		{"valid 5 fields", "i32 27, i32 0, i32 0, i32 16777216, i32 0", 5, false},
		{"valid 1 field", "i32 42", 1, false},
		{"per-cpu hash 5 fields", "i32 9, i32 4, i32 8, i32 1024, i32 0", 5, false},
		{"per-cpu array 5 fields", "i32 6, i32 0, i32 8, i32 256, i32 0", 5, false},
		{"lru hash 5 fields", "i32 9, i32 4, i32 8, i32 1024, i32 0", 5, false},
		{"prog array 5 fields", "i32 3, i32 4, i32 4, i32 8, i32 0", 5, false},
		{"array of maps 7 fields", "i32 12, i32 4, i32 4, i32 16, i32 0, i32 0, i32 0", 7, false},
		{"lpm trie 5 fields", "i32 11, i32 8, i32 8, i32 1024, i32 1", 5, false},
		{"malformed value", "i32 abc, i32 1", 0, true},
		{"empty string", "", 0, true},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got := parseI32Initializer(tt.input)
			if tt.wantNil {
				if got != nil {
					t.Fatalf("expected nil, got %v", got)
				}
				return
			}
			if len(got) != tt.wantLen {
				t.Fatalf("expected %d values, got %d: %v", tt.wantLen, len(got), got)
			}
		})
	}
}

func TestSanitizeBTFNamesModule(t *testing.T) {
	tests := []struct {
		name string
		in   string
		want string
	}{
		{
			name: "dots in name and linkageName; distinct and flags preserved",
			in: `!5 = distinct !DISubprogram(name: "main.handle", linkageName: "main.handle", ` +
				`spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)`,
			want: `!5 = distinct !DISubprogram(name: "main_handle", linkageName: "main_handle", ` +
				`spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)`,
		},
		{
			name: "no dot left untouched",
			in:   `!5 = !DISubprogram(name: "handle")`,
			want: `!5 = !DISubprogram(name: "handle")`,
		},
		{
			name: "multiple dots and a slash",
			in:   `!5 = !DISubprogram(name: "internal/task.start.func1")`,
			want: `!5 = !DISubprogram(name: "internal_task_start_func1")`,
		},
		{
			name: "method",
			in:   `!5 = distinct !DISubprogram(name: "(*main.ptRegs).parm2", spFlags: DISPFlagDefinition)`,
			want: `!5 = distinct !DISubprogram(name: "__main_ptRegs__parm2", spFlags: DISPFlagDefinition)`,
		},
		{
			name: "TinyGo string constant",
			in:   `!5 = distinct !DIGlobalVariable(name: "main$string.1", isLocal: true, isDefinition: true)`,
			want: `!5 = distinct !DIGlobalVariable(name: "main_string_1", isLocal: true, isDefinition: true)`,
		},
		{
			name: "pointer type loses name",
			in:   `!5 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "unsafe.Pointer", baseType: !6)`,
			want: `!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6)`,
		},
		{
			name: "pointer type without name untouched",
			in:   `!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6)`,
			want: `!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6)`,
		},
		{
			name: "Go basic types get their C names",
			in:   `!5 = !DIBasicType(name: "uint64", size: 64, encoding: DW_ATE_unsigned)`,
			want: `!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)`,
		},
		{
			name: "bool",
			in:   `!5 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)`,
			want: `!5 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)`,
		},
		{
			name: "non-type metadata ignored",
			in:   `!5 = !DIFile(filename: "a.b.go", directory: "x.y")`,
			want: `!5 = !DIFile(filename: "a.b.go", directory: "x.y")`,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m, err := ir.Parse(tt.in + "\n")
			if err != nil {
				t.Fatal(err)
			}
			sanitizeBTFNamesModule(m)
			if got := strings.TrimSpace(ir.Serialize(m)); got != tt.want {
				t.Errorf("got  %s\nwant %s", got, tt.want)
			}
		})
	}
}

func TestStripStringDebugInfoModule(t *testing.T) {
	tests := []struct {
		name string
		in   string
		want string
	}{
		{
			name: "string constant",
			in:   `@"main$string" = internal unnamed_addr constant [4 x i8] c"%d\0A\00", align 1, !dbg !1`,
			want: `@"main$string" = internal unnamed_addr constant [4 x i8] c"%d\0A\00", align 1`,
		},
		{
			name: "numbered string constant",
			in:   `@"main$string.1" = internal unnamed_addr constant [3 x i8] c"x\0A\00", align 1, !dbg !3`,
			want: `@"main$string.1" = internal unnamed_addr constant [3 x i8] c"x\0A\00", align 1`,
		},
		{
			name: "variable keeps its debug info",
			in:   `@main.count = global i64 0, section ".bss", align 8, !dbg !5`,
			want: `@main.count = global i64 0, section ".bss", align 8, !dbg !5`,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m, err := ir.Parse(tt.in + "\n")
			if err != nil {
				t.Fatal(err)
			}
			stripStringDebugInfoModule(m)
			if got := strings.TrimSpace(ir.Serialize(m)); got != tt.want {
				t.Errorf("got  %s\nwant %s", got, tt.want)
			}
		})
	}
}

func TestRewriteMapForBTFModule_PerMapStructs(t *testing.T) {
	src := strings.Join([]string{
		`%main.bpfMapDef = type { i32, i32, i32, i32, i32 }`,
		`@main.counts = global %main.bpfMapDef { i32 1, i32 4, i32 8, i32 1024, i32 0 }, section ".maps", align 4, !dbg !0`,
		`@main.events = global %main.bpfMapDef { i32 27, i32 0, i32 0, i32 65536, i32 0 }, section ".maps", align 4, !dbg !3`,
		`!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())`,
		`!1 = distinct !DIGlobalVariable(name: "main.counts", scope: !9, file: !9, type: !2, isLocal: false, isDefinition: true)`,
		`!2 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfMapDef", baseType: !5)`,
		`!3 = !DIGlobalVariableExpression(var: !4, expr: !DIExpression())`,
		`!4 = distinct !DIGlobalVariable(name: "main.events", scope: !9, file: !9, type: !2, isLocal: false, isDefinition: true)`,
		`!5 = !DICompositeType(tag: DW_TAG_structure_type, name: "main.bpfMapDef", size: 160, elements: !{})`,
		`!9 = !DIFile(filename: "x.go", directory: "/")`,
	}, "\n") + "\n"
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatal(err)
	}
	if err := rewriteMapForBTFModule(m); err != nil {
		t.Fatal(err)
	}
	out := ir.Serialize(m)

	structType := func(varName string) string {
		re := regexp.MustCompile(`DIGlobalVariable\(name: "` + varName + `".*?type: (!\d+)`)
		mat := re.FindStringSubmatch(out)
		if mat == nil {
			t.Fatalf("no DIGlobalVariable for %s in:\n%s", varName, out)
		}
		return mat[1]
	}
	countsT, eventsT := structType("main.counts"), structType("main.events")
	if countsT == "!2" || eventsT == "!2" {
		t.Fatalf("map still points at shared typedef: counts=%s events=%s", countsT, eventsT)
	}
	if countsT == eventsT {
		t.Fatalf("maps share struct %s", countsT)
	}
	for _, want := range []string{"count: 1024", "count: 65536", "count: 27", "count: 8"} {
		if !strings.Contains(out, want) {
			t.Errorf("output missing %q", want)
		}
	}
	for _, want := range []string{
		`@main.counts = global { ptr, ptr, ptr, ptr, ptr } zeroinitializer`,
		// TinyGo gives every struct of six (or five) uint32 fields this type, such as an XDP program's xdp_md, so
		// its fields must keep their offsets.
		`%main.bpfMapDef = type { i32, i32, i32, i32, i32 }`,
	} {
		if !strings.Contains(out, want) {
			t.Errorf("output missing %q:\n%s", want, out)
		}
	}
}

func TestRewriteMapForBTFModule_BrokenDebugChain(t *testing.T) {
	src := strings.Join([]string{
		`%main.bpfMapDef = type { i32, i32, i32, i32, i32 }`,
		`@main.m = global %main.bpfMapDef { i32 1, i32 4, i32 4, i32 1, i32 0 }, section ".maps", align 4, !dbg !0`,
		`!0 = !DIFile(filename: "x.go", directory: "/")`,
	}, "\n") + "\n"
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatal(err)
	}
	err = rewriteMapForBTFModule(m)
	var de *diag.Errors
	if !errors.As(err, &de) || !strings.Contains(err.Error(), "DIGlobalVariableExpression") {
		t.Fatalf("want diag error about DIGlobalVariableExpression, got %v", err)
	}
}

func TestMapBTFPassModule(t *testing.T) {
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
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			err := mapBTFPassModule(tt.module)
			if (err != nil) != tt.wantErr {
				t.Fatalf("mapBTFPassModule() error = %v, wantErr %v", err, tt.wantErr)
			}
		})
	}
}

func TestCollectMapRenames(t *testing.T) {
	tests := []struct {
		name    string
		entries []ir.TopLevelEntry
		want    int
	}{
		{
			name: "map global with prefix",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Global: &ir.Global{Name: "main.events", Section: ".maps"}, Raw: `@main.events = global %main.bpfMapDef section ".maps"`},
			},
			want: 1,
		},
		{
			name: "no dot in name",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Global: &ir.Global{Name: "events", Section: ".maps"}, Raw: `@events = global %bpfMapDef section ".maps"`},
			},
			want: 0,
		},
		{
			name: "not a maps section",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Global: &ir.Global{Name: "main.counter"}, Raw: `@main.counter = global i32 0`},
			},
			want: 0,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			got := collectMapRenames(m)
			if len(got) != tt.want {
				t.Errorf("collectMapRenames() = %d renames, want %d", len(got), tt.want)
			}
		})
	}
}

func TestApplyRenames(t *testing.T) {
	tests := []struct {
		name        string
		entryRaw    string
		funcRaw     string
		bodyRaw     []string
		renames     []mapRename
		wantInEntry string
		wantAbsent  string
	}{
		{
			name:        "renames refs in entries, function, and body",
			entryRaw:    `@main.events = global i32 0`,
			funcRaw:     "define i32 @f(ptr @main.events) {",
			bodyRaw:     []string{"  store ptr @main.events, ptr %0"},
			renames:     []mapRename{{oldRef: "@main.events", newRef: "@events"}},
			wantInEntry: "@events",
			wantAbsent:  "@main.events",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			fn := &ir.Function{
				Raw:     tt.funcRaw,
				BodyRaw: tt.bodyRaw,
			}
			m := &ir.Module{
				Entries: []ir.TopLevelEntry{
					{Kind: ir.TopGlobal, Raw: tt.entryRaw},
					{Kind: ir.TopFunction, Function: fn, Raw: fn.Raw},
				},
			}
			applyRenames(m, tt.renames)

			if !strings.Contains(m.Entries[0].Raw, tt.wantInEntry) {
				t.Error("entry raw not renamed")
			}
			if strings.Contains(fn.Raw, tt.wantAbsent) {
				t.Error("function raw not renamed")
			}
			if len(fn.Blocks) == 0 {
				t.Fatal("expected blocks to be populated")
			}
			for _, block := range fn.Blocks {
				for _, inst := range block.Instructions {
					if strings.Contains(inst.Raw, tt.wantAbsent) {
						t.Error("instruction body not renamed")
					}
				}
			}
		})
	}
}

func TestDetectMapFieldCount(t *testing.T) {
	tests := []struct {
		name    string
		types   []*ir.TypeDef
		want    int
		wantErr bool
	}{
		{
			name:  "5-field map",
			types: []*ir.TypeDef{{Name: "%main.bpfMapDef", Fields: []string{"i32", "i32", "i32", "i32", "i32"}}},
			want:  5,
		},
		{
			name:  "no bpfMapDef defaults to 5",
			types: []*ir.TypeDef{{Name: "%main.otherType"}},
			want:  5,
		},
		{
			name:    "too few fields",
			types:   []*ir.TypeDef{{Name: "%main.bpfMapDef", Fields: []string{"i32"}, Raw: "bad"}},
			wantErr: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{TypeDefs: tt.types}
			got, err := detectMapFieldCount(m)
			if tt.wantErr {
				if err == nil {
					t.Fatal("expected error")
				}
				return
			}
			if err != nil {
				t.Fatalf("unexpected error: %v", err)
			}
			if got != tt.want {
				t.Errorf("detectMapFieldCount() = %d, want %d", got, tt.want)
			}
		})
	}
}

func TestCollectMapDefs(t *testing.T) {
	tests := []struct {
		name    string
		entries []ir.TopLevelEntry
		fc      int
		want    int
		wantErr bool
	}{
		{
			name: "zeroinitializer map",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Global: &ir.Global{Name: "events"},
					Raw: `@events = global %main.bpfMapDef zeroinitializer, section ".maps"`},
			},
			fc:   5,
			want: 1,
		},
		{
			name:    "empty",
			entries: []ir.TopLevelEntry{},
			fc:      5,
			want:    0,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			got, err := collectMapDefs(m, tt.fc)
			if tt.wantErr {
				if err == nil {
					t.Fatal("expected error")
				}
				return
			}
			if err != nil {
				t.Fatalf("unexpected error: %v", err)
			}
			if len(got) != tt.want {
				t.Errorf("collectMapDefs() = %d, want %d", len(got), tt.want)
			}
		})
	}
}

func TestCollectMapDefs_initializer(t *testing.T) {
	// Tests the inline initializer (non-zeroinitializer) path
	entries := []ir.TopLevelEntry{
		{Kind: ir.TopGlobal, Global: &ir.Global{Name: "events"},
			Raw: `@events = global %main.bpfMapDef { i32 27, i32 4, i32 8, i32 1024, i32 0 }, section ".maps", align 4`},
	}
	m := &ir.Module{Entries: entries}
	got, err := collectMapDefs(m, 5)
	if err != nil {
		t.Fatal(err)
	}
	if len(got) != 1 {
		t.Fatalf("expected 1 map, got %d", len(got))
	}
	if got[0].values[0] != 27 {
		t.Errorf("first field = %d, want 27", got[0].values[0])
	}
}

func TestRewriteMapGlobalInModule_zeroinitializer(t *testing.T) {
	// Tests the fallback path where reMapGlobal doesn't match but reMapGlobalZero does
	raw := `@events = global %main.bpfMapDef zeroinitializer, section ".maps", align 4`
	m := &ir.Module{
		Entries: []ir.TopLevelEntry{
			{Kind: ir.TopGlobal, Global: &ir.Global{Name: "events"}, Raw: raw},
		},
	}
	rewriteMapGlobalInModule(m, 0, "events", "ptr, ptr, ptr, ptr, ptr")
	if !strings.Contains(m.Entries[0].Raw, "zeroinitializer") {
		t.Logf("raw: %s", m.Entries[0].Raw)
		// Should have been rewritten
	}
	if !strings.Contains(m.Entries[0].Raw, "{ ptr, ptr, ptr, ptr, ptr }") {
		t.Errorf("expected ptr fields in rewritten global, got: %s", m.Entries[0].Raw)
	}
}

func TestMapBTFPassModule_error_propagation(t *testing.T) {
	// mapBTFPassModule with a bad bpfMapDef type (too few fields) should propagate error
	m := &ir.Module{
		TypeDefs: []*ir.TypeDef{{Name: "%main.bpfMapDef", Fields: []string{"i32"}, Raw: "%main.bpfMapDef = type { i32 }"}},
	}
	err := mapBTFPassModule(m)
	if err == nil {
		t.Fatal("expected error from bad bpfMapDef field count")
	}
}

func TestCollectMapRenames_emptyAfterDot(t *testing.T) {
	// A map named "main." (dot at end) should not produce a rename with empty stripped name
	entries := []ir.TopLevelEntry{
		{Kind: ir.TopGlobal, Global: &ir.Global{Name: "main."}, Raw: `@main. = global %bpfMapDef section ".maps"`},
	}
	m := &ir.Module{Entries: entries}
	got := collectMapRenames(m)
	if len(got) != 0 {
		t.Errorf("expected 0 renames for name ending in dot, got %d", len(got))
	}
}

func TestCollectMapDefsMultiError(t *testing.T) {
	tests := []struct {
		name     string
		entries  []ir.TopLevelEntry
		fc       int
		wantErrs int
	}{
		{
			name: "two malformed maps produce two errors",
			entries: []ir.TopLevelEntry{
				{
					Kind:   ir.TopGlobal,
					Global: &ir.Global{Name: "map_a"},
					Raw:    `@map_a = global %main.bpfMapDef { i32 1, i32 2 }, section ".maps"`,
				},
				{
					Kind:   ir.TopGlobal,
					Global: &ir.Global{Name: "map_b"},
					Raw:    `@map_b = global %main.bpfMapDef { i32 1, i32 2, i32 3 }, section ".maps"`,
				},
			},
			fc:       5,
			wantErrs: 2,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			_, err := collectMapDefs(m, tt.fc)
			if err == nil {
				t.Fatal("expected error")
			}
			var merr *diag.Errors
			if !errors.As(err, &merr) {
				t.Fatalf("expected *diag.Errors, got %T", err)
			}
			if len(merr.Errs) != tt.wantErrs {
				t.Fatalf("expected %d errors, got %d: %v", tt.wantErrs, len(merr.Errs), merr.Errs)
			}
		})
	}
}

func TestRewriteMapForBTFModule(t *testing.T) {
	tests := []struct {
		name string
		src  []string
		want []string
	}{
		{
			name: "bpfMapDef declared in package main",
			src: []string{
				`%main.bpfMapDef = type { i32, i32, i32, i32, i32 }`,
				`@main.events = global %main.bpfMapDef { i32 27, i32 0, i32 0, i32 4096, i32 0 }, align 4, !dbg !0`,
				`!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())`,
				`!1 = distinct !DIGlobalVariable(name: "main.events", scope: !9, file: !9, type: !2, isLocal: false, isDefinition: true)`,
				`!2 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfMapDef", baseType: !5)`,
				`!5 = !DICompositeType(tag: DW_TAG_structure_type, size: 160, elements: !{})`,
				`!9 = !DIFile(filename: "x.go", directory: "/")`,
			},
			want: []string{
				`@main.events = global { ptr, ptr, ptr, ptr, ptr } zeroinitializer`,
				`%main.bpfMapDef = type { i32, i32, i32, i32, i32 }`,
				"count: 27",
				"count: 4096",
			},
		},
		{
			name: "MapDef from the bpf package",
			src: []string{
				`%"github.com/kyleseneker/tinybpf/bpf.MapDef" = type { i32, i32, i32, i32, i32, i32 }`,
				`@main.events = global %"github.com/kyleseneker/tinybpf/bpf.MapDef" { i32 27, i32 0, i32 0, i32 4096, i32 0, i32 0 }, align 4, !dbg !0`,
				`!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())`,
				`!1 = distinct !DIGlobalVariable(name: "main.events", scope: !9, file: !9, type: !2, isLocal: false, isDefinition: true)`,
				`!2 = !DIDerivedType(tag: DW_TAG_typedef, name: "github.com/kyleseneker/tinybpf/bpf.MapDef", baseType: !5)`,
				`!5 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, elements: !{})`,
				`!9 = !DIFile(filename: "x.go", directory: "/")`,
			},
			want: []string{
				`@main.events = global { ptr, ptr, ptr, ptr, ptr, ptr } zeroinitializer`,
				`%"github.com/kyleseneker/tinybpf/bpf.MapDef" = type { i32, i32, i32, i32, i32, i32 }`,
				"count: 27",
				"count: 4096",
			},
		},
		{
			// TinyGo gives a struct of six uint32 fields, such as XDP's xdp_md, the MapDef type.
			name: "struct sharing the MapDef type keeps its field offsets",
			src: []string{
				`%"github.com/kyleseneker/tinybpf/bpf.MapDef" = type { i32, i32, i32, i32, i32, i32 }`,
				`@main.events = global %"github.com/kyleseneker/tinybpf/bpf.MapDef" { i32 27, i32 0, i32 0, i32 4096, i32 0, i32 0 }, align 4, !dbg !0`,
				`define i32 @xdp_prog(ptr %ctx) {`,
				`entry:`,
				`  %0 = getelementptr inbounds %"github.com/kyleseneker/tinybpf/bpf.MapDef", ptr %ctx, i32 0, i32 1`,
				`  %1 = load i32, ptr %0, align 4`,
				`  ret i32 %1`,
				`}`,
				`!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())`,
				`!1 = distinct !DIGlobalVariable(name: "main.events", scope: !9, file: !9, type: !2, isLocal: false, isDefinition: true)`,
				`!2 = !DIDerivedType(tag: DW_TAG_typedef, name: "github.com/kyleseneker/tinybpf/bpf.MapDef", baseType: !5)`,
				`!5 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, elements: !{})`,
				`!9 = !DIFile(filename: "x.go", directory: "/")`,
			},
			want: []string{
				`@main.events = global { ptr, ptr, ptr, ptr, ptr, ptr } zeroinitializer`,
				`%"github.com/kyleseneker/tinybpf/bpf.MapDef" = type { i32, i32, i32, i32, i32, i32 }`,
				`  %0 = getelementptr inbounds %"github.com/kyleseneker/tinybpf/bpf.MapDef", ptr %ctx, i32 0, i32 1`,
			},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m, err := ir.Parse(strings.Join(tt.src, "\n") + "\n")
			if err != nil {
				t.Fatal(err)
			}
			if err := rewriteMapForBTFModule(m); err != nil {
				t.Fatal(err)
			}
			out := ir.Serialize(m)
			for _, want := range tt.want {
				if !strings.Contains(out, want) {
					t.Errorf("missing %q in:\n%s", want, out)
				}
			}
		})
	}
}
