package transform

import (
	"fmt"
	"regexp"
	"strings"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// callbackCallee is the prefix of the callee of a bpf.Callback call, an instantiation of the generic function.
var callbackCallee = `@"` + bpfPackage + `.Callback[`

// reCallbackArgs matches the arguments TinyGo passes for a function value, its closure context and its function,
// capturing the function, before the callee's own closure context.
var reCallbackArgs = regexp.MustCompile(`^ptr \S+, ptr (@\S+), ptr \S+$`)

// callbacksModule replaces each bpf.Callback(fn) call with fn's address, which a helper such as bpf_loop or
// bpf_timer_set_callback takes as its callback, as C passes a static function's name. llc loads the address with a
// relocation the loader turns into a reference to the function, which extract-programs keeps as a subprogram.
func callbacksModule(m *ir.Module) error {
	defined := make(map[string]bool, len(m.Functions))
	for _, fn := range m.Functions {
		defined["@"+ir.QuoteIdent(fn.Name)] = true
	}
	var errs []error
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				if inst.Kind != ir.InstCall || inst.Call == nil || !strings.HasPrefix(inst.Call.Callee, callbackCallee) {
					continue
				}
				mat := reCallbackArgs.FindStringSubmatch(strings.TrimSpace(inst.Call.Args))
				if mat == nil || !defined[mat[1]] {
					errs = append(errs, fmt.Errorf("%s: bpf.Callback takes a package-level function of the program, got %q",
						fn.Name, strings.TrimSpace(inst.Call.Args)))
					continue
				}
				// A no-op that names the function's address; opt folds it into the call that takes the callback.
				inst.Raw = fmt.Sprintf("  %s = getelementptr i8, ptr %s, i64 0%s", inst.SSAName, mat[1], dbgSuffix(inst.Raw))
				inst.Kind = ir.InstOther
				inst.Call = nil
				inst.Modified = false
				fn.Modified = true
			}
		}
	}
	return diag.WrapErrors(diag.StageTransform, "callbacks", errs,
		"pass bpf.Callback a package-level function, such as bpf.Callback(timerFired)")
}
