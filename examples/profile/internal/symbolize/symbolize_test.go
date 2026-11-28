package symbolize

import (
	"debug/elf"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
)

func TestLookup(t *testing.T) {
	syms := []symbol{{addr: 0x1000, size: 0x10, name: "a"}, {addr: 0x2000, name: "b"}}
	for _, tt := range []struct {
		addr uint64
		want string
	}{
		{0x0fff, ""}, {0x1000, "a"}, {0x100f, "a"}, {0x1010, ""}, {0x2000, "b"}, {0x9000, "b"},
	} {
		s, ok := lookup(syms, tt.addr)
		if got := map[bool]string{true: s.name, false: ""}[ok]; got != tt.want {
			t.Errorf("lookup(%#x) = %q, want %q", tt.addr, got, tt.want)
		}
	}
}

func TestSymbolizeGoBinary(t *testing.T) {
	exe := buildBurn(t)
	start := symbolValue(t, exe, "main.burnCPU")
	ef, err := openELF(exe)
	if err != nil {
		t.Fatal(err)
	}
	s, ok := ef.symbolize(fileOffset(t, ef, start+8))
	if !ok || s.Name != "main.burnCPU" || s.Offset != 8 {
		t.Fatalf("symbolize = %+v, %v; want main.burnCPU+0x8", s, ok)
	}
	if !strings.HasSuffix(s.File, "cmd/burn/main.go") || s.Line == 0 {
		t.Errorf("source line = %s:%d, want cmd/burn/main.go", s.File, s.Line)
	}
}

// buildBurn cross-compiles the burn command for Linux and returns its path.
func buildBurn(t *testing.T) string {
	t.Helper()
	goTool, err := exec.LookPath("go")
	if err != nil {
		t.Skip("needs the go tool to build the burn command")
	}
	exe := filepath.Join(t.TempDir(), "burn")
	cmd := exec.Command(goTool, "build", "-o", exe, "../../cmd/burn")
	cmd.Env = append(os.Environ(), "GOOS=linux", "GOARCH="+runtime.GOARCH, "CGO_ENABLED=0")
	if out, err := cmd.CombinedOutput(); err != nil {
		t.Fatalf("build burn command: %v\n%s", err, out)
	}
	return exe
}

// symbolValue returns the address of the named symbol in the ELF file at path.
func symbolValue(t *testing.T, path, name string) uint64 {
	t.Helper()
	f, err := elf.Open(path)
	if err != nil {
		t.Fatal(err)
	}
	defer func() { _ = f.Close() }()
	syms, err := f.Symbols()
	if err != nil {
		t.Fatal(err)
	}
	for _, s := range syms {
		if s.Name == name {
			return s.Value
		}
	}
	t.Fatalf("%s not found", name)
	return 0
}

// fileOffset returns the file offset that a loaded segment maps to vaddr, as a mapped address translates to.
func fileOffset(t *testing.T, ef *elfFile, vaddr uint64) uint64 {
	t.Helper()
	for _, p := range ef.progs {
		if vaddr >= p.Vaddr && vaddr < p.Vaddr+p.Filesz {
			return vaddr - p.Vaddr + p.Off
		}
	}
	t.Fatalf("no segment maps %#x", vaddr)
	return 0
}
