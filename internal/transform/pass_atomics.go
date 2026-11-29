package transform

import (
	"regexp"
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// reSeqCstAtomicAdd matches a seq_cst atomicrmw add, capturing the text before and after the ordering.
var reSeqCstAtomicAdd = regexp.MustCompile(`^(.*= atomicrmw (?:volatile )?add .*) seq_cst(,.*)?$`)

// singleThreadScope is the sync scope TinyGo gives atomics when built with -scheduler=none.
const singleThreadScope = ` syncscope("singlethread")`

// systemScopeAtomicsModule removes the single-thread sync scope from every atomic instruction. TinyGo built with
// -scheduler=none runs one goroutine and scopes atomics to it, but a BPF program runs on every CPU at once, so its
// atomics must order accesses across CPUs.
func systemScopeAtomicsModule(m *ir.Module) {
	for _, fn := range m.Functions {
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				if strings.Contains(inst.Raw, singleThreadScope) {
					inst.Raw = strings.ReplaceAll(inst.Raw, singleThreadScope, "")
					inst.Modified = true
					fn.Modified = true
				}
			}
		}
	}
}

// reAtomicLoadStore matches an atomic load or store, capturing the instruction up to "atomic", its operands, and
// its alignment and metadata, around its sync scope and ordering.
var reAtomicLoadStore = regexp.MustCompile(
	`^(\s*(?:%\S+ = )?(?:load|store) )atomic (?:volatile )?(.*?)(?: syncscope\("[^"]*"\))? ` +
		`(?:unordered|monotonic|acquire|release|acq_rel|seq_cst)(, align .*)$`)

// lowerAtomicLoadsStoresModule turns each atomic load and store, such as sync/atomic.LoadUint32's and StoreUint32's,
// into a volatile one, as C BPF programs read and write shared values with READ_ONCE and WRITE_ONCE. llc emits
// atomic loads and stores only at -mcpu=v4, as load-acquire and store-release instructions, which kernels before 6.15
// reject, and rejects sequentially consistent ones, which sync/atomic's are; a naturally aligned volatile access is a
// single load or store instruction, which no other CPU sees half done.
func lowerAtomicLoadsStoresModule(m *ir.Module) {
	for _, fn := range m.Functions {
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				if lowered := reAtomicLoadStore.ReplaceAllString(inst.Raw, "${1}volatile ${2}${3}"); lowered != inst.Raw {
					inst.Raw = lowered
					inst.Modified = true
					fn.Modified = true
				}
			}
		}
	}
}

// reSSARef matches a reference to a local value or label.
var reSSARef = regexp.MustCompile(`%[-A-Za-z0-9$._]+`)

// relaxUnusedAtomicAddsModule gives monotonic ordering to each seq_cst atomic add whose result is unused, such as
// sync/atomic.AddUint32's when the new value is discarded. llc emits BPF's non-fetching atomic add for these, which
// kernels before 5.12 accept, instead of atomic_fetch_add, which it emits for seq_cst since LLVM 20 at -mcpu=v3.
// The non-fetching add is what clang emits for __sync_fetch_and_add at v1 and v2, and at every version before LLVM 20.
func relaxUnusedAtomicAddsModule(m *ir.Module) {
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		relaxUnusedAtomicAdds(fn)
	}
}

// relaxUnusedAtomicAdds gives monotonic ordering to fn's seq_cst atomic adds whose results are unused.
func relaxUnusedAtomicAdds(fn *ir.Function) {
	ir.EnsureBlocks(fn)
	used := map[string]bool{}
	var adds []*ir.Instruction
	for _, block := range fn.Blocks {
		for _, inst := range block.Instructions {
			rhs := inst.Raw
			if inst.SSAName != "" {
				_, rhs, _ = strings.Cut(inst.Raw, " = ")
				if reSeqCstAtomicAdd.MatchString(inst.Raw) {
					adds = append(adds, inst)
				}
			}
			for _, ref := range reSSARef.FindAllString(rhs, -1) {
				used[ref] = true
			}
		}
	}
	for _, inst := range adds {
		if used[inst.SSAName] {
			continue
		}
		inst.Raw = reSeqCstAtomicAdd.ReplaceAllString(inst.Raw, "$1 monotonic$2")
		inst.Modified = true
		fn.Modified = true
	}
}
