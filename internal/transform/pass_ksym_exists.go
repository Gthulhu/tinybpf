package transform

import (
	"fmt"
	"regexp"
	"strings"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// ksymExistsCallee is the prefix of the callee of a bpf.KsymExists call, an instantiation of the generic function.
var ksymExistsCallee = `@"` + bpfPackage + `.KsymExists[`

// reFuncValueArgs matches the arguments TinyGo passes for a function value, its closure context and its function,
// capturing the function, before the callee's own closure context.
var reFuncValueArgs = regexp.MustCompile(`^ptr \S+, ptr (@\S+), ptr \S+$`)

// reExternVarArgs matches the arguments TinyGo passes for a pointer, the address of a //go:extern kernel variable,
// capturing the variable, before the callee's closure context.
var reExternVarArgs = regexp.MustCompile(`^ptr (@\S+), ptr \S+$`)

// ksymExistsModule replaces each bpf.KsymExists(kfunc) call with a test of the kfunc's address, as C's
// bpf_ksym_exists tests a __weak __ksym extern's, and declares the kfunc a weak extern, so the loader resolves the
// address to 0, and the program loads, on a kernel without it. A kfunc with a flavor, a ___ suffix, is weak too.
func ksymExistsModule(m *ir.Module) error {
	externs := map[string]bool{}
	for _, g := range m.Globals {
		if strings.HasPrefix(g.Linkage, "external") && g.Initializer == "" {
			externs["@"+ir.QuoteIdent(g.Name)] = true
		}
	}
	weak := map[string]bool{}
	var errs []error
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				if inst.Kind != ir.InstCall || inst.Call == nil || !strings.HasPrefix(inst.Call.Callee, ksymExistsCallee) {
					continue
				}
				if err := rewriteKsymExistsCall(fn, inst, externs, weak); err != nil {
					errs = append(errs, err)
				}
			}
		}
	}
	markWeakDeclares(m, weak)
	return diag.WrapErrors(diag.StageTransform, "ksym-exists", errs,
		"pass bpf.KsymExists a kfunc declared in package main, such as bpf.KsymExists(bpfKfuncScxBpfNow)")
}

// rewriteKsymExistsCall replaces a bpf.KsymExists call with a comparison of its kfunc or kernel variable with null,
// and records the symbol in weak.
func rewriteKsymExistsCall(fn *ir.Function, inst *ir.Instruction, externs, weak map[string]bool) error {
	args := strings.TrimSpace(inst.Call.Args)
	mat := reFuncValueArgs.FindStringSubmatch(args)
	if mat == nil {
		mat = reExternVarArgs.FindStringSubmatch(args)
	}
	if mat == nil || (!strings.HasPrefix(mat[1], "@main.bpfKfunc") && !externs[mat[1]]) {
		return fmt.Errorf("%s: bpf.KsymExists takes a kfunc, a function named bpfKfunc... "+
			"declared without a body in package main, or the address of a //go:extern kernel variable, got %q",
			fn.Name, args)
	}
	weak[mat[1][1:]] = true
	inst.Raw = fmt.Sprintf("  %s = icmp ne ptr %s, null%s", inst.SSAName, mat[1], dbgSuffix(inst.Raw))
	inst.Kind = ir.InstOther
	inst.Call = nil
	inst.Modified = false
	fn.Modified = true
	return nil
}

// markWeakDeclares declares the kfuncs in weak, and every kfunc with a flavor, extern_weak.
func markWeakDeclares(m *ir.Module, weak map[string]bool) {
	for _, d := range m.Declares {
		// A kfunc with a flavor names a version of it that only some kernels have, which compat headers declare
		// __weak, as C's scx_bpf_dispatch___compat.
		if strings.HasPrefix(d.Name, "main.bpfKfunc") && strings.Contains(d.Name, "___") {
			weak[d.Name] = true
		}
		if weak[d.Name] && !strings.Contains(d.Raw, "extern_weak") {
			d.Raw = strings.Replace(d.Raw, "declare ", "declare extern_weak ", 1)
		}
	}
	for i := range m.Entries {
		e := &m.Entries[i]
		if e.Kind == ir.TopDeclare && e.Declare != nil && weak[e.Declare.Name] {
			e.Raw = e.Declare.Raw
		}
	}
}
