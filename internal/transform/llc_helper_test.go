package transform

import (
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"

	"github.com/cilium/ebpf"
)

// compileWithLLC compiles transformed IR to a BPF object with llc, returning the object's path; it skips the test
// when llc is not on PATH.
func compileWithLLC(t *testing.T, ir string) string {
	t.Helper()
	llc, err := exec.LookPath("llc")
	if err != nil {
		t.Skip("llc not found on PATH")
	}
	dir := t.TempDir()
	ll, obj := filepath.Join(dir, "prog.ll"), filepath.Join(dir, "prog.o")
	if err := os.WriteFile(ll, []byte(ir), 0o600); err != nil {
		t.Fatal(err)
	}
	if b, err := exec.Command(llc, "-march=bpf", "-mcpu=v3", "-filetype=obj", "-o", obj, ll).CombinedOutput(); err != nil {
		t.Fatalf("llc: %v\n%s", err, b)
	}
	return obj
}

// loadWithLLC compiles transformed IR with llc and loads the object's collection spec.
func loadWithLLC(t *testing.T, ir string) *ebpf.CollectionSpec {
	t.Helper()
	spec, err := ebpf.LoadCollectionSpec(compileWithLLC(t, ir))
	if err != nil {
		t.Fatalf("load object: %v", err)
	}
	return spec
}

// checkContains reports each of want that out lacks.
func checkContains(t *testing.T, out string, want ...string) {
	t.Helper()
	for _, w := range want {
		if !strings.Contains(out, w) {
			t.Errorf("output lacks %q:\n%s", w, out)
		}
	}
}
