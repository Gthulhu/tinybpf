package transform

import (
	"bytes"
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestFinalizeModule(t *testing.T) {
	tests := []struct {
		name           string
		funcName       string
		orphanDeclName string
		wantLicense    bool
		wantOrphanGone bool
	}{
		{
			name:           "adds license and removes orphan declares",
			funcName:       "my_func",
			orphanDeclName: "unused_func",
			wantLicense:    true,
			wantOrphanGone: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			fn := &ir.Function{Name: tt.funcName, Raw: "define i32 @" + tt.funcName + "() {"}
			orphanDecl := &ir.Declare{Name: tt.orphanDeclName, Raw: "declare void @" + tt.orphanDeclName + "()"}
			m := &ir.Module{
				Functions: []*ir.Function{fn},
				Declares:  []*ir.Declare{orphanDecl},
				Entries: []ir.TopLevelEntry{
					{Kind: ir.TopDeclare, Declare: orphanDecl, Raw: orphanDecl.Raw},
					{Kind: ir.TopBlank, Raw: ""},
					{Kind: ir.TopFunction, Function: fn, Raw: fn.Raw},
					{Kind: ir.TopBlank, Raw: ""},
				},
			}
			finalizeModule(m, nil, nil)
			hasLicense := false
			for _, g := range m.Globals {
				if g.Section == "license" {
					hasLicense = true
				}
			}
			if hasLicense != tt.wantLicense {
				t.Errorf("license present = %v, want %v", hasLicense, tt.wantLicense)
			}
			if tt.wantOrphanGone {
				for _, e := range m.Entries {
					if e.Kind == ir.TopDeclare && !e.Removed && e.Declare != nil && e.Declare.Name == tt.orphanDeclName {
						t.Error("unreferenced declare should be cleaned up")
					}
				}
			}
		})
	}
}

func TestStripKfuncPrefixModule(t *testing.T) {
	tests := []struct {
		name         string
		declName     string
		declRaw      string
		bodyRaw      []string
		wantDeclName string
		wantNoPrefix bool
		wantStripArg bool
	}{
		{
			name:     "renames kfunc declares and strips context args",
			declName: "main.bpfKfuncMyHelper",
			declRaw:  "declare ptr @main.bpfKfuncMyHelper(ptr, i32, ptr)",
			bodyRaw: []string{
				"entry:",
				"  %0 = call ptr @main.bpfKfuncMyHelper(ptr %ctx, i32 42, ptr undef)",
			},
			wantDeclName: "my_helper",
			wantNoPrefix: true,
			wantStripArg: true,
		},
		{
			name:         "no kfuncs is no-op",
			declName:     "main.bpfMapLookupElem",
			declRaw:      "declare ptr @main.bpfMapLookupElem(ptr)",
			bodyRaw:      []string{"entry:", "  ret void"},
			wantDeclName: "main.bpfMapLookupElem",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			decl := &ir.Declare{Name: tt.declName, Raw: tt.declRaw}
			fn := &ir.Function{
				Name:    "my_prog",
				Raw:     "define i32 @my_prog() {",
				BodyRaw: tt.bodyRaw,
			}
			m := &ir.Module{
				Functions: []*ir.Function{fn},
				Declares:  []*ir.Declare{decl},
				Entries: []ir.TopLevelEntry{
					{Kind: ir.TopDeclare, Declare: decl, Raw: decl.Raw},
					{Kind: ir.TopBlank, Raw: ""},
					{Kind: ir.TopFunction, Function: fn, Raw: fn.Raw},
				},
			}
			stripKfuncPrefixModule(m)

			if decl.Name != tt.wantDeclName {
				t.Errorf("declare name = %q, want %q", decl.Name, tt.wantDeclName)
			}
			if tt.wantNoPrefix && strings.Contains(m.Entries[0].Raw, "main.bpfKfunc") {
				t.Error("declare Raw still contains main.bpfKfunc prefix")
			}
			if tt.wantStripArg {
				ir.EnsureBlocks(fn)
				for _, block := range fn.Blocks {
					for _, inst := range block.Instructions {
						if inst.Kind == ir.InstCall && inst.Call != nil &&
							inst.Call.Callee == "@my_helper" {
							if strings.Contains(inst.Call.Args, "ptr undef") {
								t.Error("trailing ptr undef not stripped from kfunc call args")
							}
						}
					}
				}
			}
		})
	}
}

func TestAddLicenseModule(t *testing.T) {
	tests := []struct {
		name        string
		globals     []*ir.Global
		entries     []ir.TopLevelEntry
		functions   []*ir.Function
		wantAdded   bool
		wantGlobals int
	}{
		{
			name: "adds license when missing with func entry",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Raw: "@g = global i32 0"},
				{Kind: ir.TopBlank, Raw: ""},
				{Kind: ir.TopFunction, Function: &ir.Function{Name: "my_func", Raw: "define i32 @my_func() {"}},
				{Kind: ir.TopBlank, Raw: ""},
			},
			functions:   []*ir.Function{{Name: "my_func", Raw: "define i32 @my_func() {"}},
			wantAdded:   true,
			wantGlobals: 1,
		},
		{
			name:        "adds license when no func entry (appends)",
			entries:     []ir.TopLevelEntry{{Kind: ir.TopGlobal, Raw: "@g = global i32 0"}},
			wantAdded:   true,
			wantGlobals: 1,
		},
		{
			name:        "skips when license global exists",
			globals:     []*ir.Global{{Name: "_license", Section: "license"}},
			wantGlobals: 1,
		},
		{
			name: "skips when license in entry Raw",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Global: &ir.Global{Name: "_license"}, Raw: `@_license = global [4 x i8] c"GPL\00", section "license"`},
			},
			wantGlobals: 0,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{
				Globals:   tt.globals,
				Entries:   tt.entries,
				Functions: tt.functions,
			}
			before := len(m.Globals)
			addLicenseModule(m)
			if tt.wantAdded {
				found := false
				for _, g := range m.Globals {
					if g.Section == "license" {
						found = true
					}
				}
				if !found {
					t.Error("expected license global to be added")
				}
			} else if tt.wantGlobals > 0 {
				if len(m.Globals) != before {
					t.Error("should not add duplicate license")
				}
			}
		})
	}
}

func TestRemoveUnreferencedDeclares(t *testing.T) {
	tests := []struct {
		name        string
		entries     []ir.TopLevelEntry
		wantRemoved []bool
	}{
		{
			name: "keeps referenced and removes unreferenced declares",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopDeclare, Declare: &ir.Declare{Name: "used", Raw: "declare void @used()"}, Raw: "declare void @used()"},
				{Kind: ir.TopDeclare, Declare: &ir.Declare{Name: "unused", Raw: "declare void @unused()"}, Raw: "declare void @unused()"},
				{Kind: ir.TopFunction, Function: &ir.Function{Name: "f", Raw: "define i32 @f() { call void @used() }"}, Raw: "define i32 @f() { call void @used() }"},
			},
			wantRemoved: []bool{false, true, false},
		},
		{
			name: "declare with Removed flag propagates to entry",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopDeclare, Declare: &ir.Declare{Name: "already_removed", Removed: true, Raw: "declare void @already_removed()"}, Raw: "declare void @already_removed()"},
			},
			wantRemoved: []bool{true},
		},
		{
			name: "removes attr comment preceding unreferenced declare",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopComment, Raw: "; Function Attrs: nounwind"},
				{Kind: ir.TopDeclare, Declare: &ir.Declare{Name: "unused", Raw: "declare void @unused()"}, Raw: "declare void @unused()"},
			},
			wantRemoved: []bool{true, true},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			refs := buildModuleIdentRefs(m)
			removeUnreferencedDeclares(m, refs)
			for i, want := range tt.wantRemoved {
				if m.Entries[i].Removed != want {
					t.Errorf("entry %d Removed = %v, want %v", i, m.Entries[i].Removed, want)
				}
			}
		})
	}
}

func TestRemoveUnreferencedGlobals(t *testing.T) {
	tests := []struct {
		name        string
		wantRemoved []bool
	}{
		{
			name:        "keeps used and section globals, removes unused",
			wantRemoved: []bool{false, true, false},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			fn := &ir.Function{Name: "f", Raw: "define i32 @f() {", BodyRaw: []string{"  load i32, ptr @used_g"}}
			usedG := &ir.Global{Name: "used_g", Raw: "@used_g = global i32 0"}
			unusedG := &ir.Global{Name: "unused_g", Raw: "@unused_g = global i32 0"}
			sectionG := &ir.Global{Name: "sec_g", Section: "license", Raw: `@sec_g = global [4 x i8] c"GPL\00", section "license"`}
			m := &ir.Module{
				Entries: []ir.TopLevelEntry{
					{Kind: ir.TopGlobal, Global: usedG, Raw: usedG.Raw},
					{Kind: ir.TopGlobal, Global: unusedG, Raw: unusedG.Raw},
					{Kind: ir.TopGlobal, Global: sectionG, Raw: sectionG.Raw},
					{Kind: ir.TopFunction, Function: fn, Raw: fn.Raw},
				},
			}
			refs := buildModuleIdentRefs(m)
			removeUnreferencedGlobals(m, refs)
			for i, want := range tt.wantRemoved {
				if m.Entries[i].Removed != want {
					t.Errorf("entry %d Removed = %v, want %v", i, m.Entries[i].Removed, want)
				}
			}
		})
	}
}

func TestRemoveUnusedAttrGroups(t *testing.T) {
	tests := []struct {
		name        string
		funcRaw     string
		attrGroups  []struct{ id, body string }
		wantRemoved []bool
	}{
		{
			name:        "keeps referenced attr group, removes unused",
			funcRaw:     "define i32 @f() #0 {",
			attrGroups:  []struct{ id, body string }{{"0", "nounwind"}, {"1", "readonly"}},
			wantRemoved: []bool{false, true},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			entries := []ir.TopLevelEntry{
				{Kind: ir.TopFunction, Function: &ir.Function{Raw: tt.funcRaw}},
			}
			for _, ag := range tt.attrGroups {
				entries = append(entries, ir.TopLevelEntry{
					Kind:      ir.TopAttrGroup,
					AttrGroup: &ir.AttrGroup{ID: ag.id, Body: ag.body},
				})
			}
			m := &ir.Module{Entries: entries}
			removeUnusedAttrGroups(m)
			for i, want := range tt.wantRemoved {
				// attr group entries start at index 1
				if m.Entries[i+1].Removed != want {
					t.Errorf("attr #%s Removed = %v, want %v", tt.attrGroups[i].id, m.Entries[i+1].Removed, want)
				}
			}
		})
	}
}

func TestBuildModuleIdentRefs(t *testing.T) {
	tests := []struct {
		name     string
		entries  []ir.TopLevelEntry
		wantRefs map[string]int
	}{
		{
			name: "tracks global and function references",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Raw: `@my_global = global i32 42`},
				{Kind: ir.TopFunction, Function: &ir.Function{
					Raw:     `define i32 @my_func(ptr %ctx) {`,
					BodyRaw: []string{"  %0 = load i32, ptr @my_global"},
				}},
			},
			wantRefs: map[string]int{"@my_global": 2, "@my_func": 1},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			refs := buildModuleIdentRefs(m)
			for ident, wantCount := range tt.wantRefs {
				if len(refs[ident]) != wantCount {
					t.Errorf("%s referenced in %d entries, want %d", ident, len(refs[ident]), wantCount)
				}
			}
		})
	}
}

func TestIdentReferencedElsewhere(t *testing.T) {
	tests := []struct {
		name   string
		refs   map[string][]int
		ident  string
		defIdx int
		want   bool
	}{
		{"referenced elsewhere", map[string][]int{"@foo": {0, 3}}, "@foo", 0, true},
		{"only self-reference", map[string][]int{"@foo": {2}}, "@foo", 2, false},
		{"no references", map[string][]int{}, "@foo", 0, false},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := identReferencedElsewhere(tt.refs, tt.ident, tt.defIdx); got != tt.want {
				t.Errorf("got %v, want %v", got, tt.want)
			}
		})
	}
}

func TestIsAttrComment(t *testing.T) {
	tests := []struct {
		name  string
		entry ir.TopLevelEntry
		want  bool
	}{
		{"attrs comment", ir.TopLevelEntry{Kind: ir.TopComment, Raw: "; Function Attrs: nounwind"}, true},
		{"other comment", ir.TopLevelEntry{Kind: ir.TopComment, Raw: "; some comment"}, false},
		{"removed", ir.TopLevelEntry{Kind: ir.TopComment, Raw: "; Function Attrs:", Removed: true}, false},
		{"wrong kind", ir.TopLevelEntry{Kind: ir.TopBlank, Raw: "; Function Attrs:"}, false},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := isAttrComment(tt.entry); got != tt.want {
				t.Errorf("got %v, want %v", got, tt.want)
			}
		})
	}
}

func TestCollectUsedAttrIDsFromModule(t *testing.T) {
	tests := []struct {
		name       string
		funcRaw    string
		attrIDs    []string
		wantUsed   []string
		wantUnused []string
	}{
		{
			name:       "identifies used and unused attr IDs",
			funcRaw:    `define i32 @f(ptr %ctx) #0 {`,
			attrIDs:    []string{"0", "1"},
			wantUsed:   []string{"0"},
			wantUnused: []string{"1"},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			entries := []ir.TopLevelEntry{
				{Kind: ir.TopFunction, Function: &ir.Function{
					Raw:     tt.funcRaw,
					BodyRaw: []string{"  ret i32 0"},
				}},
			}
			for _, id := range tt.attrIDs {
				entries = append(entries, ir.TopLevelEntry{
					Kind:      ir.TopAttrGroup,
					AttrGroup: &ir.AttrGroup{ID: id, Body: "nounwind"},
				})
			}
			m := &ir.Module{Entries: entries}
			used := collectUsedAttrIDsFromModule(m)
			for _, id := range tt.wantUsed {
				if !used[id] {
					t.Errorf("attr #%s should be used", id)
				}
			}
			for _, id := range tt.wantUnused {
				if used[id] {
					t.Errorf("attr #%s should not be used", id)
				}
			}
		})
	}
}

func TestMarkOrphanedAttrCommentsInModule(t *testing.T) {
	tests := []struct {
		name        string
		entries     []ir.TopLevelEntry
		wantRemoved []bool
	}{
		{
			name: "keeps comment before function, removes orphaned comment",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopComment, Raw: "; Function Attrs: nounwind"},
				{Kind: ir.TopFunction, Function: &ir.Function{Raw: "define i32 @f() {"}},
				{Kind: ir.TopComment, Raw: "; Function Attrs: readonly"},
				{Kind: ir.TopMetadata, Raw: "!0 = !{}"},
			},
			wantRemoved: []bool{false, false, true, false},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			markOrphanedAttrCommentsInModule(m)
			for i, want := range tt.wantRemoved {
				if m.Entries[i].Removed != want {
					t.Errorf("entry %d Removed = %v, want %v", i, m.Entries[i].Removed, want)
				}
			}
		})
	}
}

func TestCompactModuleEntries(t *testing.T) {
	tests := []struct {
		name      string
		entries   []ir.TopLevelEntry
		wantKinds []ir.TopLevelKind
	}{
		{
			name: "removes duplicates blanks and removed entries",
			entries: []ir.TopLevelEntry{
				{Kind: ir.TopGlobal, Raw: "@g = global i32 0"},
				{Kind: ir.TopBlank, Raw: ""},
				{Kind: ir.TopBlank, Raw: ""},
				{Kind: ir.TopFunction, Raw: "define i32 @f() {", Removed: true},
				{Kind: ir.TopBlank, Raw: ""},
				{Kind: ir.TopDeclare, Raw: "declare void @d()"},
				{Kind: ir.TopBlank, Raw: ""},
			},
			wantKinds: []ir.TopLevelKind{ir.TopGlobal, ir.TopBlank, ir.TopDeclare, ir.TopBlank},
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{Entries: tt.entries}
			compactModuleEntries(m)

			var kinds []ir.TopLevelKind
			for _, e := range m.Entries {
				kinds = append(kinds, e.Kind)
			}
			for i, e := range m.Entries {
				if e.Removed {
					t.Errorf("entry %d should not be removed after compaction", i)
				}
			}
			if len(kinds) != len(tt.wantKinds) {
				t.Fatalf("got %d entries, want %d: %v", len(kinds), len(tt.wantKinds), kinds)
			}
			for i := range tt.wantKinds {
				if kinds[i] != tt.wantKinds[i] {
					t.Errorf("entry %d kind = %d, want %d", i, kinds[i], tt.wantKinds[i])
				}
			}
		})
	}
}

func TestStripAbortCallsModule(t *testing.T) {
	src := `; ModuleID = 'test'
target triple = "bpf"

declare void @abort() #0

define i32 @xdp_filter(ptr %0) {
entry:
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %panic, label %ok

panic:
  call void @abort()
  unreachable

ok:
  ret i32 0
}

attributes #0 = { noreturn }
`
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatalf("parse: %v", err)
	}
	var buf bytes.Buffer
	stripAbortCallsModule(m, &buf)

	for _, fn := range m.Functions {
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				if inst.Call != nil && strings.Contains(inst.Call.Callee, "abort") {
					t.Errorf("abort call survived in AST: %q", inst.Raw)
				}
				if strings.Contains(inst.Raw, "@abort") {
					t.Errorf("abort survived in Raw: %q", inst.Raw)
				}
			}
		}
	}
	for _, e := range m.Entries {
		if e.Removed {
			continue
		}
		if e.Kind == ir.TopDeclare && e.Declare != nil && e.Declare.Name == "abort" {
			t.Error("declare @abort should be removed")
		}
	}
	if diag := buf.String(); !strings.Contains(diag, "stripped 1 call(s) from TinyGo panic paths") {
		t.Errorf("expected diagnostic mentioning 1 stripped call, got %q", diag)
	}
}

func TestStripRuntimePanicCalls(t *testing.T) {
	src := `define i32 @prog(ptr %ctx) {
entry:
  %p = call align 4 ptr @runtime.alloc(i64 8, ptr null, ptr undef)
  %isnil = icmp eq ptr %ctx, null
  br i1 %isnil, label %deref.throw, label %ok

ok:
  ret i32 0

deref.throw:
  call void @runtime.nilPanic(ptr undef), !dbg !5
    #dbg_value(ptr %ctx, !6, !DIExpression(), !5)
  unreachable, !dbg !5
}
`
	m, err := ir.Parse(src)
	if err != nil {
		t.Fatal(err)
	}
	var buf strings.Builder
	stripAbortCallsModule(m, &buf)
	out := ir.Serialize(m)
	if strings.Contains(out, "runtime.nilPanic") {
		t.Errorf("panic call survived:\n%s", out)
	}
	if !strings.Contains(out, "@runtime.alloc(") {
		t.Errorf("runtime call not on a panic path was removed:\n%s", out)
	}
	if !strings.Contains(out, "unreachable") {
		t.Errorf("unreachable terminator was removed:\n%s", out)
	}
	if !strings.Contains(buf.String(), "stripped 1 call(s)") {
		t.Errorf("diagnostic = %q", buf.String())
	}
}

func TestRewriteUnreachableModule(t *testing.T) {
	tests := []struct {
		name       string
		retType    string
		body       string
		wantRet    string
		wantNoTrap bool
		wantDiag   bool
	}{
		{
			name:     "void return replaces unreachable",
			retType:  "void",
			body:     "entry:\n  unreachable",
			wantRet:  "ret void",
			wantDiag: true,
		},
		{
			name:     "i32 return replaces unreachable",
			retType:  "i32",
			body:     "entry:\n  unreachable",
			wantRet:  "ret i32 0",
			wantDiag: true,
		},
		{
			name:     "ptr return replaces unreachable",
			retType:  "ptr",
			body:     "entry:\n  unreachable",
			wantRet:  "ret ptr null",
			wantDiag: true,
		},
		{
			name:     "aggregate return replaces unreachable",
			retType:  "{ i32, i1 }",
			body:     "entry:\n  unreachable",
			wantRet:  "ret { i32, i1 } zeroinitializer",
			wantDiag: true,
		},
		{
			name:     "named struct return replaces unreachable",
			retType:  "%main.event",
			body:     "entry:\n  unreachable",
			wantRet:  "ret %main.event zeroinitializer",
			wantDiag: true,
		},
		{
			name:     "no unreachable is no-op",
			retType:  "i32",
			body:     "entry:\n  ret i32 0",
			wantDiag: false,
		},
		{
			name:       "strips llvm.trap call",
			retType:    "i32",
			body:       "entry:\n  tail call void @llvm.trap()\n  unreachable",
			wantRet:    "ret i32 0",
			wantNoTrap: true,
			wantDiag:   true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			fn := &ir.Function{
				Name:    "test_fn",
				RetType: tt.retType,
				Raw:     "define " + tt.retType + " @test_fn() {",
				BodyRaw: strings.Split(tt.body, "\n"),
			}
			trapDecl := &ir.Declare{Name: "llvm.trap", Raw: "declare void @llvm.trap()"}
			m := &ir.Module{
				Functions: []*ir.Function{fn},
				Entries: []ir.TopLevelEntry{
					{Kind: ir.TopDeclare, Declare: trapDecl, Raw: trapDecl.Raw},
					{Kind: ir.TopFunction, Function: fn, Raw: fn.Raw},
				},
			}
			var buf bytes.Buffer
			if err := rewriteUnreachableModule(m, &buf); err != nil {
				t.Fatalf("unexpected error: %v", err)
			}
			diag := buf.String()
			if tt.wantDiag && !strings.Contains(diag, "rewrote") {
				t.Errorf("expected rewrite diagnostic, got %q", diag)
			}
			if !tt.wantDiag && diag != "" {
				t.Errorf("expected no diagnostic, got %q", diag)
			}
			ir.EnsureBlocks(fn)
			if tt.wantRet != "" && !blockContainsRaw(fn, tt.wantRet) {
				t.Errorf("expected instruction %q in function body", tt.wantRet)
			}
			if tt.wantNoTrap && blockContainsTrap(fn) {
				t.Error("llvm.trap call survived")
			}
		})
	}
}

func blockContainsRaw(fn *ir.Function, want string) bool {
	for _, block := range fn.Blocks {
		for _, inst := range block.Instructions {
			if strings.TrimSpace(inst.Raw) == want {
				return true
			}
		}
	}
	return false
}

func blockContainsTrap(fn *ir.Function) bool {
	for _, block := range fn.Blocks {
		for _, inst := range block.Instructions {
			if isTrapCall(inst) {
				return true
			}
		}
	}
	return false
}

func TestWarnStackUsage(t *testing.T) {
	tests := []struct {
		name    string
		body    string
		wantMsg string
	}{
		{
			name:    "large alloca triggers warning",
			body:    `  %buf = alloca [400 x i8], align 1`,
			wantMsg: "[transform] test_func: estimated stack usage ~400 bytes",
		},
		{
			name:    "small alloca no warning",
			body:    `  %buf = alloca [16 x i8], align 1`,
			wantMsg: "",
		},
		{
			name: "multiple allocas sum",
			body: `  %a = alloca [200 x i8], align 1
  %b = alloca [200 x i8], align 1`,
			wantMsg: "[transform] test_func: estimated stack usage ~400 bytes",
		},
		{
			name:    "no alloca no warning",
			body:    `  ret i32 0`,
			wantMsg: "",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m := &ir.Module{
				Functions: []*ir.Function{
					{Name: "test_func", BodyRaw: strings.Split(tt.body, "\n")},
				},
			}
			var buf bytes.Buffer
			warnStackUsage(m, &buf)
			got := buf.String()
			if tt.wantMsg == "" {
				if got != "" {
					t.Errorf("expected no warning, got: %s", got)
				}
			} else {
				if !strings.Contains(got, tt.wantMsg) {
					t.Errorf("expected warning containing %q, got: %q", tt.wantMsg, got)
				}
			}
		})
	}
}
