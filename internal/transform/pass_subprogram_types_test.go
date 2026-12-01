package transform

import (
	"strings"
	"testing"

	"github.com/cilium/ebpf/btf"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// Two functions of one Go parameter list, (p unsafe.Pointer), which TinyGo gives one subroutine type of its
// parameters alone, returning different types, and a function without results.
const subprogramTypesIR = `define internal i32 @main.f(ptr %p, ptr %context) !dbg !10 {
entry:
  ret i32 0
}

define internal ptr @main.g(ptr %p, ptr %context) !dbg !11 {
entry:
  ret ptr %p
}

define internal void @main.h(ptr %context) !dbg !12 {
entry:
  ret void
}

!llvm.dbg.cu = !{!1}
!1 = distinct !DICompileUnit(language: DW_LANG_C99, file: !2, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!2 = !DIFile(filename: "main.go", directory: "/src")
!3 = !DISubroutineType(types: !4)
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "unsafe.Pointer", baseType: null, size: 64)
!6 = !DISubroutineType(types: !7)
!7 = !{}
!10 = distinct !DISubprogram(name: "main.f", scope: !2, file: !2, line: 1, type: !3, spFlags: DISPFlagDefinition, unit: !1)
!11 = distinct !DISubprogram(name: "main.g", scope: !2, file: !2, line: 2, type: !3, spFlags: DISPFlagDefinition, unit: !1)
!12 = distinct !DISubprogram(name: "main.h", scope: !2, file: !2, line: 3, type: !6, spFlags: DISPFlagDefinition, unit: !1)
`

func TestSubprogramTypes(t *testing.T) {
	m, err := ir.Parse(subprogramTypesIR)
	if err != nil {
		t.Fatal(err)
	}
	if err := subprogramTypesModule(m); err != nil {
		t.Fatal(err)
	}
	out := ir.Serialize(m)
	checkContains(t, out,
		// f returns int, g a pointer, each with p's type as its parameter; h returns nothing and takes nothing.
		`!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)`,
		`!14 = !DISubroutineType(types: !{!13, !5})`,
		`!10 = distinct !DISubprogram(name: "main.f", scope: !2, file: !2, line: 1, type: !14,`,
		`!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)`,
		`!16 = !DISubroutineType(types: !{!15, !5})`,
		`type: !16,`,
		`!17 = !DISubroutineType(types: !{null})`,
		`type: !17,`)
}

func TestSubprogramTypesSkipsOtherProducers(t *testing.T) {
	m, err := ir.Parse(strings.Replace(subprogramTypesIR, `producer: "TinyGo"`, `producer: "clang"`, 1))
	if err != nil {
		t.Fatal(err)
	}
	if err := subprogramTypesModule(m); err != nil {
		t.Fatal(err)
	}
	if out := ir.Serialize(m); strings.Contains(out, "!13 =") {
		t.Errorf("rewrote a non-TinyGo subprogram:\n%s", out)
	}
}

// The object's BTF gives f the FUNC_PROTO int (void *), not void * (), the first parameter taken for the result.
func TestSubprogramTypesBTF(t *testing.T) {
	m, err := ir.Parse(strings.Replace(subprogramTypesIR, "define internal i32 @main.f(ptr %p, ptr %context)",
		`define i32 @main.f(ptr %p, ptr %context) section "xdp"`, 1))
	if err != nil {
		t.Fatal(err)
	}
	if err := subprogramTypesModule(m); err != nil {
		t.Fatal(err)
	}
	ll := "target triple = \"bpf\"\n" + ir.Serialize(m) +
		"!llvm.module.flags = !{!90}\n!90 = !{i32 2, !\"Debug Info Version\", i32 3}\n"
	spec := loadWithLLC(t, ll)
	prog := spec.Programs["main.f"]
	if prog == nil {
		t.Fatalf("no main.f in %v", spec.Programs)
	}
	fn := btf.FuncMetadata(&prog.Instructions[0])
	if fn == nil {
		t.Fatal("main.f has no BTF FUNC")
	}
	proto, ok := fn.Type.(*btf.FuncProto)
	if !ok {
		t.Fatalf("main.f's type is %v", fn.Type)
	}
	if ret, ok := proto.Return.(*btf.Int); !ok || ret.Name != "int" || len(proto.Params) != 1 {
		t.Errorf("main.f's FUNC_PROTO = %v, want int (void *)", proto)
	} else if _, ok := proto.Params[0].Type.(*btf.Pointer); !ok {
		t.Errorf("main.f's parameter = %v, want a pointer", proto.Params[0].Type)
	}
}
