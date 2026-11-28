package loader

import (
	"debug/elf"
	"encoding/binary"
	"fmt"

	"golang.org/x/arch/x86/x86asm"
)

// arm64Ret is the encoding of RET (to X30), the only return instruction the Go compiler emits on arm64.
const arm64Ret = 0xd65f03c0

// returnOffsets returns the offsets of the return instructions in symbol's code in the executable at path. A
// uprobe at each one sees the function's results, which a uretprobe cannot do safely for a Go function: it
// replaces the return address on the goroutine stack, which the Go runtime's stack unwinding then fails on.
func returnOffsets(path, symbol string) ([]uint64, error) {
	f, err := elf.Open(path)
	if err != nil {
		return nil, err
	}
	defer func() { _ = f.Close() }()

	syms, err := f.Symbols()
	if err != nil {
		return nil, fmt.Errorf("read symbols of %s: %w", path, err)
	}
	for _, sym := range syms {
		if sym.Name != symbol || elf.ST_TYPE(sym.Info) != elf.STT_FUNC {
			continue
		}
		if int(sym.Section) >= len(f.Sections) {
			return nil, fmt.Errorf("symbol %s has no section", symbol)
		}
		sec := f.Sections[sym.Section]
		data, err := sec.Data()
		if err != nil {
			return nil, fmt.Errorf("read %s: %w", sec.Name, err)
		}
		start := sym.Value - sec.Addr
		if sym.Value < sec.Addr || start+sym.Size > uint64(len(data)) {
			return nil, fmt.Errorf("symbol %s lies outside %s", symbol, sec.Name)
		}
		offsets, err := findReturns(data[start:start+sym.Size], f.Machine)
		if err != nil {
			return nil, fmt.Errorf("%s: %w", symbol, err)
		}
		if len(offsets) == 0 {
			return nil, fmt.Errorf("%s has no return instructions", symbol)
		}
		return offsets, nil
	}
	return nil, fmt.Errorf("symbol %s not found in %s", symbol, path)
}

// findReturns returns the offsets of the return instructions in a function's machine code.
func findReturns(code []byte, machine elf.Machine) ([]uint64, error) {
	var offsets []uint64
	switch machine {
	case elf.EM_X86_64:
		for off := 0; off < len(code); {
			inst, err := x86asm.Decode(code[off:], 64)
			if err != nil {
				return nil, fmt.Errorf("decode instruction at offset %d: %w", off, err)
			}
			if inst.Op == x86asm.RET {
				offsets = append(offsets, uint64(off))
			}
			off += inst.Len
		}
	case elf.EM_AARCH64:
		for off := 0; off+4 <= len(code); off += 4 {
			if binary.LittleEndian.Uint32(code[off:]) == arm64Ret {
				offsets = append(offsets, uint64(off))
			}
		}
	default:
		return nil, fmt.Errorf("finding return instructions on %s is not supported", machine)
	}
	return offsets, nil
}
