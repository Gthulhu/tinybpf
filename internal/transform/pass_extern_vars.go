package transform

import (
	"fmt"
	"regexp"
	"strings"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// Sections of extern kernel variables: Kconfig options and the kernel's own variables, C's __kconfig and __ksym.
const (
	kconfigSection = ".kconfig"
)

// reExternVarName matches the name of a variable a //go:extern directive declares: a C identifier.
var reExternVarName = regexp.MustCompile(`^[A-Za-z_][A-Za-z0-9_]*$`)

// externVarsModule makes each variable of the program that a //go:extern directive declares a kernel variable the
// loader resolves, as C declares one extern: a Kconfig option, named CONFIG_ or LINUX_ as libbpf's are, in .kconfig
// (C's __kconfig), and any other a variable of the kernel's, in .ksyms (C's __ksym), whose address a program passes
// to bpf.PerCPUPtr or bpf.ThisCPUPtr. Each is weak, as C's __weak: a missing option reads as 0, and a missing
// variable's address, which bpf.KsymExists tests, is nil. Each gets the debug info of its type, from which llc emits
// its BTF variable, extern, and its DATASEC entry.
func externVarsModule(m *ir.Module) error {
	referenced := referencedGlobals(m)
	cu, file := compileUnit(m)
	next := findMaxMetaIDFromModule(m) + 1
	var errs []error
	for _, g := range m.Globals {
		if !strings.HasPrefix(g.Linkage, "external") || g.Initializer != "" || !referenced[g.Name] ||
			!reExternVarName.MatchString(g.Name) || strings.HasPrefix(g.Name, "tinygo_") {
			continue
		}
		section := ksymsSection
		if strings.HasPrefix(g.Name, "CONFIG_") || strings.HasPrefix(g.Name, "LINUX_") {
			section = kconfigSection
		}
		g.Linkage = "extern_weak global"
		g.Section = section
		g.Modified = true
		if cu == "" {
			continue
		}
		typ, err := irTypeDI(m, g.Type, &next)
		if err != nil {
			errs = append(errs, fmt.Errorf("extern variable %s: %w", g.Name, err))
			continue
		}
		gv, gve := next, next+1
		next += 2
		appendMetaEntryToModule(m, fmt.Sprintf(
			"!%d = distinct !DIGlobalVariable(name: %q, scope: %s, file: %s, type: %s, isLocal: false, isDefinition: false)",
			gv, g.Name, cu, file, typ))
		appendMetaEntryToModule(m, fmt.Sprintf("!%d = !DIGlobalVariableExpression(var: !%d, expr: !DIExpression())", gve, gv))
		g.Metadata = append(g.Metadata, ir.MetaAttach{Key: "dbg", Value: fmt.Sprintf("!%d", gve)})
	}
	return diag.WrapErrors(diag.StageTransform, "extern-vars", errs,
		"declare a //go:extern kernel variable as a bool, an integer, or an array of bytes")
}

// referencedGlobals returns the names of the globals the module's functions refer to.
func referencedGlobals(m *ir.Module) map[string]bool {
	refs := map[string]bool{}
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				for _, mat := range reGlobalRef.FindAllStringSubmatch(inst.Raw, -1) {
					refs[mat[1]+mat[2]] = true
				}
			}
		}
	}
	return refs
}

// compileUnit returns references to the module's first DICompileUnit and its file, or "" without debug info.
func compileUnit(m *ir.Module) (cu, file string) {
	for _, mn := range m.MetadataNodes {
		if mn.Kind == "DICompileUnit" {
			return fmt.Sprintf("!%d", mn.ID), mn.Fields["file"]
		}
	}
	return "", ""
}

// reByteArray matches an IR array of bytes, capturing its length.
var reByteArray = regexp.MustCompile(`^\[(\d+) x i8\]$`)

// irTypeDI appends debug info describing IR type t, as C would declare it, and returns its reference: a bool for
// i1, a signed integer of each integer size, and an array of char for an array of bytes.
func irTypeDI(m *ir.Module, t string, next *int) (string, error) {
	add := func(format string, args ...any) string {
		ref := fmt.Sprintf("!%d", *next)
		*next++
		appendMetaEntryToModule(m, ref+" = "+fmt.Sprintf(format, args...))
		return ref
	}
	switch t {
	case "i1":
		return add(`!DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)`), nil
	case "i8":
		return add(`!DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)`), nil
	case "i16":
		return add(`!DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)`), nil
	case "i32":
		return add(`!DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)`), nil
	case "i64":
		return add(`!DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)`), nil
	}
	if mat := reByteArray.FindStringSubmatch(t); mat != nil {
		char := add(`!DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)`)
		sub := add("!DISubrange(count: %s)", mat[1])
		return add("!DICompositeType(tag: DW_TAG_array_type, baseType: %s, size: %s, elements: !{%s})",
			char, fmt.Sprint(atoiOr0(mat[1])*8), sub), nil
	}
	return "", fmt.Errorf("its type %s is not a bool, an integer, or an array of bytes", t)
}

// atoiOr0 returns the integer s holds, or 0.
func atoiOr0(s string) int {
	n := 0
	for _, c := range s {
		if c < '0' || c > '9' {
			return 0
		}
		n = n*10 + int(c-'0')
	}
	return n
}
