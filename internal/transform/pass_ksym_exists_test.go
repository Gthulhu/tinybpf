package transform

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"

	"github.com/cilium/ebpf"
	"github.com/cilium/ebpf/asm"
)

// ksymExistsIR checks for a kfunc with bpf.KsymExists before calling it, as TinyGo emits the generic call.
var ksymExistsIR = strings.Replace(strings.Replace(kfuncProgramIR, `entry:
  %0 = call ptr @main.bpfKfuncBpfTaskFromPid(i32 1, ptr undef), !dbg !13`, `entry:
  %e = call i1 @"github.com/kyleseneker/tinybpf/bpf.KsymExists[func:{basic:int32}{basic:unsafe.Pointer}]"(ptr undef, ptr @main.bpfKfuncBpfTaskFromPid, ptr undef), !dbg !13
  br i1 %e, label %has, label %done, !dbg !13

has:
  %0 = call ptr @main.bpfKfuncBpfTaskFromPid(i32 1, ptr undef), !dbg !13`, 1), `  ret i32 0, !dbg !15
}`, `  br label %done, !dbg !15

done:
  ret i32 0, !dbg !15
}

define internal i1 @"github.com/kyleseneker/tinybpf/bpf.KsymExists[func:{basic:int32}{basic:unsafe.Pointer}]"(ptr %kfunc.context, ptr %kfunc.funcptr, ptr %context) #0 {
entry:
  %0 = call i1 @"github.com/kyleseneker/tinybpf/bpf.ksymExists"(ptr undef)
  ret i1 %0
}

declare i1 @"github.com/kyleseneker/tinybpf/bpf.ksymExists"(ptr) #0`, 1)

func TestKsymExists(t *testing.T) {
	lines, err := transformLines(context.Background(), strings.Split(ksymExistsIR, "\n"),
		Options{Programs: []string{"probe"}, KernelBTF: kfuncKernelSpec(t)})
	if err != nil {
		t.Fatal(err)
	}
	out := strings.Join(lines, "\n")
	for _, want := range []string{
		"%e = icmp ne ptr @bpf_task_from_pid, null, !dbg !13",
		`extern_weak ptr @bpf_task_from_pid(i32) #0 section ".ksyms"`,
		`extern_weak void @bpf_task_release___v2(ptr) #0 section ".ksyms"`,
	} {
		if !strings.Contains(out, want) {
			t.Errorf("output lacks %q:\n%s", want, out)
		}
	}
	for _, absent := range []string{"KsymExists", "ksymExists"} {
		if strings.Contains(out, absent) {
			t.Errorf("output has %q:\n%s", absent, out)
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
	spec, err := ebpf.LoadCollectionSpec(obj)
	if err != nil {
		t.Fatalf("load object: %v", err)
	}
	// The check is a load of the kfunc's address, which the loader resolves, and the call a kfunc call.
	var loads, calls int
	for _, ins := range spec.Programs["probe"].Instructions {
		if ins.OpCode.IsDWordLoad() && ins.Reference() == "bpf_task_from_pid" {
			loads++
		}
		if ins.IsKfuncCall() || (ins.OpCode.JumpOp() == asm.Call && ins.Reference() == "bpf_task_from_pid") {
			calls++
		}
	}
	if loads != 1 || calls < 1 {
		t.Errorf("address loads = %d, kfunc calls = %d; want 1 and at least 1:\n%v", loads, calls, spec.Programs["probe"].Instructions)
	}
}

func TestKsymExistsRejectsNonKfunc(t *testing.T) {
	ir := strings.Replace(ksymExistsIR, "(ptr undef, ptr @main.bpfKfuncBpfTaskFromPid, ptr undef), !dbg !13\n  br",
		"(ptr undef, ptr @main.helper, ptr undef), !dbg !13\n  br", 1)
	_, err := transformLines(context.Background(), strings.Split(ir, "\n"), Options{Programs: []string{"probe"}})
	if err == nil || !strings.Contains(err.Error(), "bpf.KsymExists takes a kfunc") {
		t.Errorf("error = %v, want a bpf.KsymExists error", err)
	}
}

func TestKsymExistsKfuncMissingFromKernel(t *testing.T) {
	ir := strings.ReplaceAll(ksymExistsIR, "BpfTaskFromPid", "BpfNewKfunc")
	lines, err := transformLines(context.Background(), strings.Split(ir, "\n"),
		Options{Programs: []string{"probe"}, KernelBTF: kfuncKernelSpec(t)})
	if err != nil {
		t.Fatalf("a weak kfunc missing from kernel BTF: %v", err)
	}
	out := strings.Join(lines, "\n")
	if !strings.Contains(out, `extern_weak ptr @bpf_new_kfunc(i32) #0 section ".ksyms"`) ||
		!strings.Contains(out, `!DISubprogram(name: "bpf_new_kfunc"`) {
		t.Errorf("weak kfunc not declared from its IR types:\n%s", out)
	}
}
