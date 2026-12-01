package transform

import (
	"fmt"
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// subprogramTypesModule gives each function's debug info the return type LLVM expects. TinyGo describes a Go
// function's type by its parameters alone, as !DISubroutineType(types: !{params...}), while LLVM reads the first
// element as the return type and the rest as the parameters. The BTF FUNC_PROTO of every function was off by one,
// its first parameter taken for its return type, and llc 23 crashes on a function whose parameter, by its
// DILocalVariable's arg number, is past the end of the list, which opt makes possible when it drops a function's
// unused parameters and marks its type DW_CC_nocall. This pass prepends the return type, made from the function's
// IR return type, to the type of each defined function's subprogram.
func subprogramTypesModule(m *ir.Module) error {
	byID := metadataByID(m)
	c := &subprogramTypes{m: m, next: findMaxMetaIDFromModule(m) + 1, made: map[string]string{}, rets: map[string]string{}}
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		sp := byID[parseMetaID(functionDbg(fn))]
		if sp == nil || sp.Kind != "DISubprogram" || sp.Fields["type"] == "" || !fromTinyGo(sp, byID) {
			continue
		}
		st := byID[parseMetaID(sp.Fields["type"])]
		if st == nil || st.Kind != "DISubroutineType" {
			continue
		}
		params, ok := subroutineParams(st.Fields["types"], byID)
		if !ok {
			continue
		}
		ref, err := c.withReturn(sp.Fields["type"], st, params, fn.RetType)
		if err != nil {
			return fmt.Errorf("function %s: %w", fn.Name, err)
		}
		sp.SetValue("type", ref)
	}
	return nil
}

// subprogramTypes makes the subroutine types subprogramTypesModule gives functions, one for each type and return
// type, as functions share TinyGo's types.
type subprogramTypes struct {
	m    *ir.Module
	next int
	made map[string]string // TinyGo subroutine type ref + "|" + IR return type -> new subroutine type ref
	rets map[string]string // IR return type -> debug type ref
}

func (c *subprogramTypes) add(format string, args ...any) string {
	ref := fmt.Sprintf("!%d", c.next)
	c.next++
	appendMetaEntryToModule(c.m, ref+" = "+fmt.Sprintf(format, args...))
	return ref
}

// withReturn returns a subroutine type like st, whose parameters are params, returning retType.
func (c *subprogramTypes) withReturn(stRef string, st *ir.MetadataNode, params []string, retType string) (string, error) {
	key := stRef + "|" + retType
	if ref, ok := c.made[key]; ok {
		return ref, nil
	}
	ret, err := c.returnType(retType)
	if err != nil {
		return "", err
	}
	fields := []string{"types: !{" + strings.Join(append([]string{ret}, params...), ", ") + "}"}
	if flags := st.Fields["flags"]; flags != "" {
		fields = append([]string{"flags: " + flags}, fields...)
	}
	if cc := st.Fields["cc"]; cc != "" {
		fields = append([]string{"cc: " + cc}, fields...)
	}
	ref := c.add("!DISubroutineType(%s)", strings.Join(fields, ", "))
	c.made[key] = ref
	return ref, nil
}

// returnType returns the debug type of an IR return type: null for void, a C integer or bool, or a void pointer.
// TinyGo returns several results as a struct, which is described as void: BPF programs and the functions they
// call return at most one register.
func (c *subprogramTypes) returnType(t string) (string, error) {
	t = strings.TrimSpace(t)
	if ref, ok := c.rets[t]; ok {
		return ref, nil
	}
	var ref string
	switch t {
	case "", "void":
		return "null", nil
	case "i1":
		ref = c.add(`!DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)`)
	case "i8":
		ref = c.add(`!DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)`)
	case "i16":
		ref = c.add(`!DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)`)
	case "i32":
		ref = c.add(`!DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)`)
	case "i64":
		ref = c.add(`!DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)`)
	case "ptr":
		ref = c.add(`!DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)`)
	default:
		if strings.HasPrefix(t, "{") || strings.HasPrefix(t, "%") {
			return "null", nil
		}
		return "", fmt.Errorf("return type %s has no debug info equivalent", t)
	}
	c.rets[t] = ref
	return ref, nil
}

// fromTinyGo reports whether a subprogram's compile unit is TinyGo's, which describes function types without the
// return type.
func fromTinyGo(sp *ir.MetadataNode, byID map[int]*ir.MetadataNode) bool {
	cu := byID[parseMetaID(sp.Fields["unit"])]
	return cu != nil && strings.HasPrefix(cu.Fields["producer"], "TinyGo")
}

// functionDbg returns the !dbg attachment of a function definition, or "".
func functionDbg(fn *ir.Function) string {
	for _, a := range fn.Metadata {
		if a.Key == "dbg" {
			return a.Value
		}
	}
	return ""
}

// subroutineParams returns the elements of a subroutine type's types list, a reference to a tuple or an inline
// tuple, or false if it is neither.
func subroutineParams(types string, byID map[int]*ir.MetadataNode) ([]string, bool) {
	types = strings.TrimSpace(types)
	if strings.HasPrefix(types, "!{") && strings.HasSuffix(types, "}") {
		inner := strings.TrimSpace(types[2 : len(types)-1])
		if inner == "" {
			return nil, true
		}
		var elems []string
		for _, e := range strings.Split(inner, ",") {
			elems = append(elems, strings.TrimSpace(e))
		}
		return elems, true
	}
	tuple := byID[parseMetaID(types)]
	if tuple == nil || tuple.Kind != "" {
		return nil, false
	}
	return tuple.Tuple, true
}
