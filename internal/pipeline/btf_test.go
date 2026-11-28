package pipeline

import (
	"os"
	"os/exec"
	"path/filepath"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/testutil"
)

// TestFakeELFsHaveNoExterns guards the test fixtures: an undefined function symbol makes the
// BTF stage treat it as a kfunc and require kernel BTF, which made pipeline tests pass on macOS
// and fail on Linux.
func TestFakeELFsHaveNoExterns(t *testing.T) {
	dir := t.TempDir()
	minimal := filepath.Join(dir, "minimal.o")
	if err := os.WriteFile(minimal, testutil.MinimalBPFELF(), 0o600); err != nil {
		t.Fatal(err)
	}
	llc := testutil.MakeFakeTool(t, dir, "llc", testutil.LLCELFScript)
	scripted := filepath.Join(dir, "scripted.o")
	if out, err := exec.Command(llc, "-o", scripted).CombinedOutput(); err != nil {
		t.Fatalf("fake llc: %v\n%s", err, out)
	}
	for _, p := range []string{minimal, scripted} {
		syms, err := findUndefinedFuncSymbols(p)
		if err != nil {
			t.Fatalf("%s: %v", filepath.Base(p), err)
		}
		if len(syms) != 0 {
			t.Errorf("%s: fixture has undefined function symbols %v", filepath.Base(p), syms)
		}
	}
}
