package transform

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"

	"github.com/cilium/ebpf/btf"
)

// externVarsIR reads a Kconfig option and passes a kernel per-CPU variable's address to bpf_per_cpu_ptr, as
// TinyGo emits //go:extern variables, and checks for the variable with bpf.KsymExists.
const externVarsIR = `target triple = "x86_64-unknown-linux-gnu"

@CONFIG_PREEMPT_RCU = external global i1, align 1
@sd_llc_id = external global i32, align 4
@tinygo_unused = external global i32, align 4

define i32 @probe(ptr %ctx) #0 section "syscall" !dbg !10 {
entry:
  %0 = load i1, ptr @CONFIG_PREEMPT_RCU, align 1, !dbg !13
  %e = call i1 @"github.com/kyleseneker/tinybpf/bpf.KsymExists[*int32]"(ptr @sd_llc_id, ptr undef), !dbg !13
  %1 = call ptr @"github.com/kyleseneker/tinybpf/bpf.PerCPUPtr"(ptr @sd_llc_id, i32 0, ptr undef), !dbg !13
  ret i32 0, !dbg !13
}

declare ptr @"github.com/kyleseneker/tinybpf/bpf.PerCPUPtr"(ptr, i32, ptr) #0

define internal i1 @"github.com/kyleseneker/tinybpf/bpf.KsymExists[*int32]"(ptr %kfunc, ptr %context) #0 {
entry:
  ret i1 true
}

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
`

func TestExternVars(t *testing.T) {
	lines, err := transformLines(context.Background(), strings.Split(externVarsIR, "\n"), Options{Programs: []string{"probe"}})
	if err != nil {
		t.Fatal(err)
	}
	out := strings.Join(lines, "\n")
	for _, want := range []string{
		`@CONFIG_PREEMPT_RCU = extern_weak global i1, section ".kconfig", align 1, !dbg !`,
		`@sd_llc_id = extern_weak global i32, section ".ksyms", align 4, !dbg !`,
		`!DIGlobalVariable(name: "CONFIG_PREEMPT_RCU", scope: !0, file: !1, type: !`,
		"%e = icmp ne ptr @sd_llc_id, null",
		"inttoptr (i64 153 to ptr)",
	} {
		if !strings.Contains(out, want) {
			t.Errorf("output lacks %q:\n%s", want, out)
		}
	}
	if strings.Contains(out, "tinygo_unused") {
		t.Errorf("an unreferenced extern was kept:\n%s", out)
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
	f, err := os.Open(obj)
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	// cilium/ebpf's BTF reader rejects a typed .ksyms variable, so check the .kconfig one, as libbpf reads it.
	spec, err := btf.LoadSpecFromReader(f)
	if err != nil && !strings.Contains(err.Error(), ".ksyms") {
		t.Fatal(err)
	}
	if spec != nil {
		var kconfig *btf.Datasec
		if err := spec.TypeByName(".kconfig", &kconfig); err != nil {
			t.Fatalf("no .kconfig: %v", err)
		}
		if len(kconfig.Vars) != 1 || kconfig.Vars[0].Type.TypeName() != "CONFIG_PREEMPT_RCU" {
			t.Errorf(".kconfig = %v", kconfig.Vars)
		}
	}
}
