package transform

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/btf"
)

// typedMapIR is TinyGo's output for a task storage map, bpf.MapOf[int32, taskCtx], whose value holds a referenced
// kernel pointer and a struct bpf_timer, and a hash map, bpf.MapOf[uint32, uint64], which TinyGo gives the first's
// LLVM type.
const typedMapIR = `target triple = "x86_64-unknown-linux-gnu"

%"github.com/kyleseneker/tinybpf/bpf.MapOf[int32, main.taskCtx]" = type { i32, i32, i32, i32, ptr, ptr }

@main.task_ctx_stor = internal global %"github.com/kyleseneker/tinybpf/bpf.MapOf[int32, main.taskCtx]" { i32 29, i32 0, i32 1, i32 0, ptr null, ptr null }, align 8, !dbg !150
@main.priority_tasks = internal global %"github.com/kyleseneker/tinybpf/bpf.MapOf[int32, main.taskCtx]" { i32 1, i32 4096, i32 0, i32 0, ptr null, ptr null }, align 8, !dbg !179

define i32 @probe(ptr %ctx) #0 section "syscall" {
entry:
  %0 = call ptr @"github.com/kyleseneker/tinybpf/bpf.MapLookupElem"(ptr @main.priority_tasks, ptr %ctx, ptr undef)
  %1 = call ptr @"github.com/kyleseneker/tinybpf/bpf.TaskStorageGet"(ptr @main.task_ctx_stor, ptr %ctx, ptr null, i64 1, ptr undef)
  ret i32 0
}

declare ptr @"github.com/kyleseneker/tinybpf/bpf.MapLookupElem"(ptr, ptr, ptr) #0

declare ptr @"github.com/kyleseneker/tinybpf/bpf.TaskStorageGet"(ptr, ptr, ptr, i64, ptr) #0

attributes #0 = { nounwind }

!llvm.dbg.cu = !{!190}
!llvm.module.flags = !{!3, !4}

!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !DIBasicType(name: "uint64", size: 64, encoding: DW_ATE_unsigned)
!14 = !DICompositeType(tag: DW_TAG_structure_type, align: 8, elements: !15)
!15 = !{}
!32 = !DIBasicType(name: "uint32", size: 32, encoding: DW_ATE_unsigned)
!85 = !DIBasicType(name: "int32", size: 32, encoding: DW_ATE_signed)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(name: "main.task_ctx_stor", linkageName: "main.task_ctx_stor", scope: !152, file: !152, line: 25, type: !153, isLocal: false, isDefinition: true, align: 64)
!152 = !DIFile(filename: "main.go", directory: "/src")
!153 = !DIDerivedType(tag: DW_TAG_typedef, name: "github.com/kyleseneker/tinybpf/bpf.MapOf[int32, main.taskCtx]", baseType: !154)
!154 = !DICompositeType(tag: DW_TAG_structure_type, size: 256, align: 64, elements: !155)
!155 = !{!156, !157, !158, !159, !160, !162}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "Type", baseType: !32, size: 32, align: 32)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "MaxEntries", baseType: !32, size: 32, align: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "MapFlags", baseType: !32, size: 32, align: 32, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "Pinning", baseType: !32, size: 32, align: 32, offset: 96)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "key", baseType: !161, size: 64, align: 64, offset: 128)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64, align: 64, dwarfAddressSpace: 0)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "value", baseType: !163, size: 64, align: 64, offset: 192)
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 64, align: 64, dwarfAddressSpace: 0)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.taskCtx", baseType: !165)
!165 = !DICompositeType(tag: DW_TAG_structure_type, size: 256, align: 64, elements: !166)
!166 = !{!167, !170, !178}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "L2Cpumask", baseType: !168, size: 64, align: 64)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64, align: 64, dwarfAddressSpace: 0)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfKptrBpfCpumask", baseType: !14)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "Timer", baseType: !171, size: 128, align: 64, offset: 64)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreBpfTimer", baseType: !172)
!172 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !173)
!173 = !{!174}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "Opaque", baseType: !175, size: 128, align: 64)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, align: 64, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 2, lowerBound: 0)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "StartTs", baseType: !11, size: 64, align: 64, offset: 192)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(name: "main.priority_tasks", linkageName: "main.priority_tasks", scope: !152, file: !152, line: 26, type: !181, isLocal: false, isDefinition: true, align: 64)
!181 = !DIDerivedType(tag: DW_TAG_typedef, name: "github.com/kyleseneker/tinybpf/bpf.MapOf[uint32, uint64]", baseType: !182)
!182 = !DICompositeType(tag: DW_TAG_structure_type, size: 256, align: 64, elements: !183)
!183 = !{!156, !157, !158, !159, !184, !186}
!184 = !DIDerivedType(tag: DW_TAG_member, name: "key", baseType: !185, size: 64, align: 64, offset: 128)
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "value", baseType: !187, size: 64, align: 64, offset: 192)
!187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64, align: 64, dwarfAddressSpace: 0)
!190 = distinct !DICompileUnit(language: DW_LANG_C99, file: !152, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !193)
!193 = !{!150, !179}
`

func TestTypedMaps(t *testing.T) {
	lines, err := transformLines(context.Background(), strings.Split(typedMapIR, "\n"), Options{Programs: []string{"probe"}})
	if err != nil {
		t.Fatal(err)
	}
	out := strings.Join(lines, "\n")
	for _, want := range []string{
		`@task_ctx_stor = global { ptr, ptr, ptr, ptr, ptr } zeroinitializer, section ".maps", align 8`,
		`@priority_tasks = global { ptr, ptr, ptr, ptr } zeroinitializer, section ".maps", align 8`,
		`!{!"btf_type_tag", !"kptr"}`,
		`name: "bpf_cpumask", elements: !{}`,
	} {
		if !strings.Contains(out, want) {
			t.Errorf("output lacks %q:\n%s", want, out)
		}
	}

	llc, err := exec.LookPath("llc")
	if err != nil {
		t.Skip("llc not found on PATH")
	}
	dir := t.TempDir()
	ll, obj := filepath.Join(dir, "maps.ll"), filepath.Join(dir, "maps.o")
	if err := os.WriteFile(ll, []byte(out), 0o600); err != nil {
		t.Fatal(err)
	}
	if b, err := exec.Command(llc, "-march=bpf", "-mcpu=v3", "-filetype=obj", "-o", obj, ll).CombinedOutput(); err != nil {
		t.Fatalf("llc: %v\n%s", err, b)
	}
	spec, err := ebpf.LoadCollectionSpec(obj)
	if err != nil {
		t.Fatalf("load object: %v", err)
	}

	stor := spec.Maps["task_ctx_stor"]
	if stor == nil || stor.Type != ebpf.TaskStorage || stor.Flags != 1 || stor.KeySize != 4 || stor.ValueSize != 32 {
		t.Fatalf("task_ctx_stor = %+v, want task storage, flags 1, a 4-byte key and a 32-byte value", stor)
	}
	value, ok := btf.UnderlyingType(stor.Value).(*btf.Struct)
	if !ok || len(value.Members) != 3 {
		t.Fatalf("task_ctx_stor value = %v, want a struct of 3 members", stor.Value)
	}
	ptr, ok := value.Members[0].Type.(*btf.Pointer)
	if !ok {
		t.Fatalf("member %s is %v, want a pointer", value.Members[0].Name, value.Members[0].Type)
	}
	if tag, ok := ptr.Target.(*btf.TypeTag); !ok || tag.Value != "kptr" || tag.Type.TypeName() != "bpf_cpumask" {
		t.Errorf("member %s points to %v, want a kptr-tagged struct bpf_cpumask", value.Members[0].Name, ptr.Target)
	}
	if timer, ok := value.Members[1].Type.(*btf.Struct); !ok || timer.Name != "bpf_timer" || timer.Size != 16 {
		t.Errorf("member %s is %v, want struct bpf_timer of 16 bytes", value.Members[1].Name, value.Members[1].Type)
	}

	prio := spec.Maps["priority_tasks"]
	if prio == nil || prio.Type != ebpf.Hash || prio.MaxEntries != 4096 || prio.KeySize != 4 || prio.ValueSize != 8 {
		t.Fatalf("priority_tasks = %+v, want a hash map of 4096 4-byte keys and 8-byte values", prio)
	}
	if name := prio.Value.TypeName(); name != "unsigned long long" {
		t.Errorf("priority_tasks value type = %q, want unsigned long long, the C name of Go's uint64", name)
	}
}

func TestParseTypedMapInitializer(t *testing.T) {
	got, err := parseTypedMapInitializer("{ i32 29, i32 0, i32 1, i32 0, ptr null, ptr null }")
	if err != nil || len(got) != 4 || got[0] != 29 || got[2] != 1 {
		t.Errorf("parse = %v, %v", got, err)
	}
	if got, err := parseTypedMapInitializer("zeroinitializer"); err != nil || len(got) != 4 {
		t.Errorf("zeroinitializer = %v, %v", got, err)
	}
	if _, err := parseTypedMapInitializer("{ i32 %x, i32 0, i32 1, i32 0, ptr null, ptr null }"); err == nil {
		t.Error("a non-constant field: want an error")
	}
}
