package transform

import (
	"bytes"
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/btf"
)

// kfuncKernelSpec returns kernel BTF declaring bpf_task_from_pid and bpf_task_release.
func kfuncKernelSpec(t *testing.T) *btf.Spec {
	t.Helper()
	i32 := &btf.Int{Name: "int", Size: 4, Encoding: btf.Signed}
	task := &btf.Struct{Name: "task_struct", Size: 8, Members: []btf.Member{{Name: "pid", Type: i32}}}
	b, err := btf.NewBuilder([]btf.Type{
		&btf.Func{Name: "bpf_task_from_pid", Linkage: btf.GlobalFunc, Type: &btf.FuncProto{
			Return: &btf.Pointer{Target: task}, Params: []btf.FuncParam{{Name: "pid", Type: i32}},
		}},
		&btf.Func{Name: "bpf_task_release", Linkage: btf.GlobalFunc, Type: &btf.FuncProto{
			Return: &btf.Void{}, Params: []btf.FuncParam{{Name: "p", Type: &btf.Pointer{Target: &btf.Const{Type: task}}}},
		}},
	}, nil)
	if err != nil {
		t.Fatal(err)
	}
	raw, err := b.Marshal(nil, nil)
	if err != nil {
		t.Fatal(err)
	}
	spec, err := btf.LoadSpecFromReader(bytes.NewReader(raw))
	if err != nil {
		t.Fatal(err)
	}
	return spec
}

// kfuncProgramIR is a TinyGo-style program calling two kfuncs, one with a flavor, with debug info.
const kfuncProgramIR = `target triple = "x86_64-unknown-linux-gnu"

define i32 @probe(ptr %ctx) #0 section "syscall" !dbg !10 {
entry:
  %0 = call ptr @main.bpfKfuncBpfTaskFromPid(i32 1, ptr undef), !dbg !13
  call void @main.bpfKfuncBpfTaskRelease___v2(ptr %0, ptr undef), !dbg !14
  ret i32 0, !dbg !15
}

declare ptr @main.bpfKfuncBpfTaskFromPid(i32, ptr) #0

declare void @main.bpfKfuncBpfTaskRelease___v2(ptr, ptr) #0

attributes #0 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!3, !4}

!0 = distinct !DICompileUnit(language: DW_LANG_Go, file: !1, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "probe.go", directory: "/src")
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 7, !"Dwarf Version", i32 4}
!10 = distinct !DISubprogram(name: "probe", linkageName: "probe", scope: !1, file: !1, line: 3, type: !11, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DISubroutineType(types: !12)
!12 = !{null}
!13 = !DILocation(line: 4, column: 2, scope: !10)
!14 = !DILocation(line: 5, column: 2, scope: !10)
!15 = !DILocation(line: 6, column: 2, scope: !10)
`

func TestDeclareKfuncsWithKernelBTF(t *testing.T) {
	lines, err := transformLines(context.Background(), strings.Split(kfuncProgramIR, "\n"),
		Options{Programs: []string{"probe"}, KernelBTF: kfuncKernelSpec(t)})
	if err != nil {
		t.Fatal(err)
	}
	out := strings.Join(lines, "\n")
	for _, want := range []string{
		`declare !dbg !`, `ptr @bpf_task_from_pid(i32) #0 section ".ksyms"`,
		`void @bpf_task_release___v2(ptr) #0 section ".ksyms"`,
		`!DISubprogram(name: "bpf_task_from_pid"`, `!DISubprogram(name: "bpf_task_release___v2"`,
		`name: "task_struct", size: 64, elements: !{}`, "call ptr @bpf_task_from_pid(i32 1)",
		"call void @bpf_task_release___v2(ptr %0)",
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
	ll, obj := filepath.Join(dir, "probe.ll"), filepath.Join(dir, "probe.o")
	if err := os.WriteFile(ll, []byte(out), 0o600); err != nil {
		t.Fatal(err)
	}
	if b, err := exec.Command(llc, "-march=bpf", "-mcpu=v3", "-filetype=obj", "-o", obj, ll).CombinedOutput(); err != nil {
		t.Fatalf("llc: %v\n%s", err, b)
	}
	// The object's BTF and .BTF.ext load: the kfuncs' FUNC entries and .ksyms are llc's own.
	spec, err := ebpf.LoadCollectionSpec(obj)
	if err != nil {
		t.Fatalf("load object: %v", err)
	}
	if spec.Programs["probe"] == nil {
		t.Fatalf("no probe program in %v", spec.Programs)
	}
	f, err := os.Open(obj)
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	objBTF, err := btf.LoadSpecFromReader(f)
	if err != nil {
		t.Fatal(err)
	}
	var ksyms *btf.Datasec
	if err := objBTF.TypeByName(".ksyms", &ksyms); err != nil {
		t.Fatalf("no .ksyms: %v", err)
	}
	var names []string
	for _, v := range ksyms.Vars {
		fn, ok := v.Type.(*btf.Func)
		if !ok || fn.Linkage != btf.ExternFunc {
			t.Errorf(".ksyms entry %v is not an extern function", v.Type)
			continue
		}
		names = append(names, fn.Name)
	}
	if got := strings.Join(names, ","); got != "bpf_task_from_pid,bpf_task_release___v2" &&
		got != "bpf_task_release___v2,bpf_task_from_pid" {
		t.Errorf(".ksyms = %s", got)
	}
}

func TestDeclareKfuncsWithoutKernelBTF(t *testing.T) {
	lines, err := transformLines(context.Background(), strings.Split(kfuncProgramIR, "\n"),
		Options{Programs: []string{"probe"}})
	if err != nil {
		t.Fatal(err)
	}
	out := strings.Join(lines, "\n")
	if !strings.Contains(out, `declare ptr @bpf_task_from_pid(i32) #0 section ".ksyms"`) {
		t.Errorf("kfunc not declared in .ksyms without debug info:\n%s", out)
	}
	if strings.Contains(out, "!DISubprogram(name: \"bpf_task") {
		t.Error("kfunc has debug info without kernel BTF")
	}
}

func TestDeclareKfuncsMissingFromKernel(t *testing.T) {
	ir := strings.ReplaceAll(kfuncProgramIR, "BpfTaskFromPid", "BpfNoSuchKfunc")
	_, err := transformLines(context.Background(), strings.Split(ir, "\n"),
		Options{Programs: []string{"probe"}, KernelBTF: kfuncKernelSpec(t)})
	if err == nil || !strings.Contains(err.Error(), "bpf_no_such_kfunc") || !strings.Contains(err.Error(), "--kernel-btf") {
		t.Errorf("error = %v, want one naming bpf_no_such_kfunc with a --kernel-btf hint", err)
	}
}

func TestDropContextParam(t *testing.T) {
	for in, want := range map[string]string{"ptr": "", "i32, ptr": "i32", "ptr, ptr": "ptr", "i32": "i32", "": ""} {
		if got := dropContextParam(in); got != want {
			t.Errorf("dropContextParam(%q) = %q, want %q", in, got, want)
		}
	}
}

func TestFitPrototype(t *testing.T) {
	u64 := &btf.Int{Name: "u64", Size: 8}
	boolT := &btf.Int{Name: "bool", Size: 1, Encoding: btf.Bool}
	task := &btf.Pointer{Target: &btf.Struct{Name: "task_struct"}}
	// scx_bpf_dsq_move_to_local(u64 dsq_id, u64 enq_flags) since 7.1; ___v1 takes dsq_id alone.
	kernel := &btf.FuncProto{Return: boolT, Params: []btf.FuncParam{{Name: "dsq_id", Type: u64}, {Name: "enq_flags", Type: u64}}}
	got, err := fitPrototype(kernel, "i1", "i64")
	if err != nil {
		t.Fatal(err)
	}
	if got.Return != boolT || len(got.Params) != 1 || got.Params[0].Type != u64 || got.Params[0].Name != "dsq_id" {
		t.Errorf("___v1 prototype = %v %v, want bool (u64 dsq_id)", got.Return, got.Params)
	}
	// scx_bpf_dsq_insert returns bool since 6.19; ___v1 returns void.
	kernel = &btf.FuncProto{Return: boolT, Params: []btf.FuncParam{{Type: task}, {Type: u64}, {Type: u64}, {Type: u64}}}
	got, err = fitPrototype(kernel, "void", "ptr, i64, i64, i64")
	if err != nil {
		t.Fatal(err)
	}
	if _, ok := got.Return.(*btf.Void); !ok || len(got.Params) != 4 || got.Params[0].Type != task {
		t.Errorf("___v1 prototype = %v %v, want void (struct task_struct *, ...)", got.Return, got.Params)
	}
	// A parameter the kernel's version lacks, or of another kind, gets its IR type.
	got, err = fitPrototype(&btf.FuncProto{Return: &btf.Void{}, Params: []btf.FuncParam{{Type: u64}}}, "void", "ptr, i32")
	if err != nil {
		t.Fatal(err)
	}
	if p, ok := got.Params[0].Type.(*btf.Pointer); !ok || p.Target == nil {
		t.Errorf("param 0 = %v, want void *", got.Params[0].Type)
	}
	if i, ok := got.Params[1].Type.(*btf.Int); !ok || i.Size != 4 {
		t.Errorf("param 1 = %v, want a 4-byte integer", got.Params[1].Type)
	}
}
