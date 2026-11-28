// Package symbolize resolves stack addresses to function names: kernel addresses from /proc/kallsyms, and a
// process's addresses from the symbols and DWARF line tables of the ELF files it maps.
package symbolize

import (
	"bufio"
	"debug/dwarf"
	"debug/elf"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
)

// Symbol is the function containing an address.
type Symbol struct {
	Name   string
	Addr   uint64 // start of the function
	Offset uint64 // address minus Addr
	File   string // source file, when DWARF line info is present
	Line   int
}

// symbol is a function start address and name.
type symbol struct {
	addr, size uint64
	name       string
}

// lookup returns the symbol containing addr in syms, which are sorted by address; a symbol without a size
// extends to the next one.
func lookup(syms []symbol, addr uint64) (symbol, bool) {
	i := sort.Search(len(syms), func(i int) bool { return syms[i].addr > addr }) - 1
	if i < 0 || (syms[i].size > 0 && addr >= syms[i].addr+syms[i].size) {
		return symbol{}, false
	}
	return syms[i], true
}

// Kernel resolves kernel addresses.
type Kernel struct {
	syms []symbol
}

// NewKernel reads the kernel's text symbols from /proc/kallsyms, which lists real addresses only to root.
func NewKernel() (*Kernel, error) {
	f, err := os.Open("/proc/kallsyms")
	if err != nil {
		return nil, err
	}
	defer func() { _ = f.Close() }()
	k := &Kernel{}
	sc := bufio.NewScanner(f)
	for sc.Scan() {
		fields := strings.Fields(sc.Text())
		if len(fields) < 3 || !strings.ContainsAny(fields[1], "tTwW") {
			continue
		}
		addr, err := strconv.ParseUint(fields[0], 16, 64)
		if err != nil || addr == 0 {
			continue
		}
		k.syms = append(k.syms, symbol{addr: addr, name: fields[2]})
	}
	if err := sc.Err(); err != nil {
		return nil, err
	}
	sort.Slice(k.syms, func(i, j int) bool { return k.syms[i].addr < k.syms[j].addr })
	return k, nil
}

// Symbolize returns the kernel function containing addr.
func (k *Kernel) Symbolize(addr uint64) (Symbol, bool) {
	s, ok := lookup(k.syms, addr)
	if !ok {
		return Symbol{}, false
	}
	return Symbol{Name: s.name, Addr: s.addr, Offset: addr - s.addr}, true
}

// mapping is an executable file mapping from /proc/<pid>/maps.
type mapping struct {
	start, end, offset uint64
	path               string
}

// Process resolves one process's user addresses.
type Process struct {
	pid   int
	maps  []mapping
	files map[string]*elfFile
}

// NewProcess reads the file mappings of process pid; it fails once the process has exited.
func NewProcess(pid int, files map[string]*elfFile) (*Process, error) {
	maps, err := readMaps(pid)
	if err != nil {
		return nil, err
	}
	return &Process{pid: pid, maps: maps, files: files}, nil
}

// Symbolize returns the function containing addr in the file mapped there.
func (p *Process) Symbolize(addr uint64) (Symbol, bool) {
	for _, m := range p.maps {
		if addr < m.start || addr >= m.end {
			continue
		}
		f, ok := p.files[m.path]
		if !ok {
			f, _ = openELF(filepath.Join("/proc", strconv.Itoa(p.pid), "root", m.path))
			p.files[m.path] = f
		}
		if f == nil {
			return Symbol{}, false
		}
		return f.symbolize(addr - m.start + m.offset)
	}
	return Symbol{}, false
}

// readMaps returns the executable file mappings of process pid.
func readMaps(pid int) ([]mapping, error) {
	f, err := os.Open(fmt.Sprintf("/proc/%d/maps", pid))
	if err != nil {
		return nil, err
	}
	defer func() { _ = f.Close() }()
	var maps []mapping
	sc := bufio.NewScanner(f)
	for sc.Scan() {
		// 55d1c2a00000-55d1c2b4a000 r-xp 00200000 08:01 1234 /usr/bin/burn
		fields := strings.Fields(sc.Text())
		if len(fields) < 6 || !strings.Contains(fields[1], "x") || !strings.HasPrefix(fields[5], "/") {
			continue
		}
		lo, hi, _ := strings.Cut(fields[0], "-")
		start, err1 := strconv.ParseUint(lo, 16, 64)
		end, err2 := strconv.ParseUint(hi, 16, 64)
		offset, err3 := strconv.ParseUint(fields[2], 16, 64)
		if err1 != nil || err2 != nil || err3 != nil {
			continue
		}
		maps = append(maps, mapping{start: start, end: end, offset: offset, path: fields[5]})
	}
	return maps, sc.Err()
}

// elfFile is the symbol and line information of one mapped file.
type elfFile struct {
	progs []elf.ProgHeader
	syms  []symbol
	dwarf *dwarf.Data
}

// openELF reads the loadable segments, function symbols, and DWARF data of the ELF file at path.
func openELF(path string) (*elfFile, error) {
	f, err := elf.Open(path)
	if err != nil {
		return nil, err
	}
	defer func() { _ = f.Close() }()
	ef := &elfFile{}
	for _, p := range f.Progs {
		if p.Type == elf.PT_LOAD {
			ef.progs = append(ef.progs, p.ProgHeader)
		}
	}
	for _, read := range []func() ([]elf.Symbol, error){f.Symbols, f.DynamicSymbols} {
		syms, _ := read()
		for _, s := range syms {
			if elf.ST_TYPE(s.Info) == elf.STT_FUNC && s.Value != 0 {
				ef.syms = append(ef.syms, symbol{addr: s.Value, size: s.Size, name: s.Name})
			}
		}
	}
	sort.Slice(ef.syms, func(i, j int) bool { return ef.syms[i].addr < ef.syms[j].addr })
	ef.dwarf, _ = f.DWARF()
	return ef, nil
}

// symbolize returns the function at file offset off, with its source line when the file has DWARF.
func (f *elfFile) symbolize(off uint64) (Symbol, bool) {
	for _, p := range f.progs {
		if off < p.Off || off >= p.Off+p.Filesz {
			continue
		}
		vaddr := p.Vaddr + off - p.Off
		s, ok := lookup(f.syms, vaddr)
		if !ok {
			return Symbol{}, false
		}
		sym := Symbol{Name: s.name, Addr: s.addr, Offset: vaddr - s.addr}
		sym.File, sym.Line = f.line(vaddr)
		return sym, true
	}
	return Symbol{}, false
}

// line returns the source file and line of vaddr from the DWARF line table, or "" and 0.
func (f *elfFile) line(vaddr uint64) (string, int) {
	if f.dwarf == nil {
		return "", 0
	}
	r := f.dwarf.Reader()
	cu, err := r.SeekPC(vaddr)
	if err != nil {
		return "", 0
	}
	lr, err := f.dwarf.LineReader(cu)
	if err != nil || lr == nil {
		return "", 0
	}
	var entry dwarf.LineEntry
	if err := lr.SeekPC(vaddr, &entry); err != nil || entry.File == nil {
		return "", 0
	}
	return entry.File.Name, entry.Line
}

// Symbolizer resolves kernel and user addresses, caching each process's mappings and each file's symbols.
type Symbolizer struct {
	Kernel *Kernel
	procs  map[int]*Process
	files  map[string]*elfFile
}

// New returns a Symbolizer for the running kernel.
func New() (*Symbolizer, error) {
	k, err := NewKernel()
	if err != nil {
		return nil, fmt.Errorf("read kernel symbols: %w", err)
	}
	return &Symbolizer{Kernel: k, procs: map[int]*Process{}, files: map[string]*elfFile{}}, nil
}

// User returns the function containing addr in process pid.
func (s *Symbolizer) User(pid int, addr uint64) (Symbol, bool) {
	p, ok := s.procs[pid]
	if !ok {
		p, _ = NewProcess(pid, s.files)
		s.procs[pid] = p
	}
	if p == nil {
		return Symbol{}, false
	}
	return p.Symbolize(addr)
}
