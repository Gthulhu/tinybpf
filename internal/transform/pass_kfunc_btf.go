package transform

import (
	"fmt"
	"math"
	"strconv"
	"strings"

	"github.com/cilium/ebpf/btf"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// ksymsSection is the section of extern kernel symbols, which clang gives a declaration marked __ksym.
const ksymsSection = ".ksyms"

// declareKfuncsModule declares each kfunc as clang declares a C __ksym extern: in the .ksyms section, with the debug
// info of the kernel's prototype, copied from kernel BTF, and without TinyGo's context parameter. llc then emits the
// kfunc's extern BTF FUNC and its .ksyms DATASEC entry with the rest of the object's BTF, so the type IDs and strings
// .BTF.ext refers to stay valid. Without kernel BTF, the declarations keep no debug info, and the pipeline copies the
// prototypes into .BTF after code generation if it finds kernel BTF then.
func declareKfuncsModule(m *ir.Module, kfuncs map[string]bool, kernel *btf.Spec) error {
	if len(kfuncs) == 0 {
		return nil
	}
	file := firstDIFile(m)
	conv := &diConverter{m: m, next: findMaxMetaIDFromModule(m) + 1, ids: map[btf.Type]string{}}
	var errs []error
	for i := range m.Entries {
		e := &m.Entries[i]
		if e.Removed || e.Kind != ir.TopDeclare || e.Declare == nil || !kfuncs[e.Declare.Name] {
			continue
		}
		d := e.Declare
		d.Params = dropContextParam(d.Params)
		dbg := ""
		if kernel != nil && file != "" {
			proto, err := kfuncPrototype(d, strings.Contains(e.Raw, "extern_weak "), kernel)
			if err != nil {
				errs = append(errs, err)
				continue
			}
			sp, err := conv.subprogram(d.Name, proto, file)
			if err != nil {
				errs = append(errs, fmt.Errorf("kfunc %s: %w", d.Name, err))
				continue
			}
			dbg = "!dbg " + sp + " "
		}
		// Appending metadata may have moved the entries; e no longer points into them.
		e = &m.Entries[i]
		linkage := ""
		if strings.Contains(e.Raw, "extern_weak ") {
			linkage = "extern_weak "
		}
		e.Raw = fmt.Sprintf("declare %s%s%s @%s(%s) #%s section %q",
			dbg, linkage, d.RetType, ir.QuoteIdent(d.Name), d.Params, declareAttrGroup(e.Raw), ksymsSection)
		e.Raw = strings.Replace(e.Raw, " # section", " section", 1)
		d.Raw = e.Raw
		d.Modified = false
	}
	return diag.WrapErrors(diag.StageTransform, "kfunc-btf", errs,
		"build on the target kernel, or pass --kernel-btf the BTF of a kernel that registers the kfunc")
}

// kfuncPrototype returns the prototype to declare kfunc d with: the kernel's, fitted to d's parameters if d names a
// flavor, or for a weak kfunc the kernel does not have, one made from d's IR types.
func kfuncPrototype(d *ir.Declare, weak bool, kernel *btf.Spec) (*btf.FuncProto, error) {
	var fn *btf.Func
	err := kernel.TypeByName(KfuncEssentialName(d.Name), &fn)
	switch {
	case err == nil:
	case weak:
		// A weak kfunc may be missing from the kernel the object is built for: one checked with bpf.KsymExists for
		// older or newer kernels. Describe it by its IR types; the loader treats it as missing on a kernel whose
		// prototype differs.
		proto, err := irPrototype(d.RetType, d.Params)
		if err != nil {
			return nil, fmt.Errorf("kfunc %s: %w", d.Name, err)
		}
		return proto, nil
	default:
		return nil, fmt.Errorf("kfunc %s: %w", KfuncEssentialName(d.Name), err)
	}
	proto, ok := fn.Type.(*btf.FuncProto)
	if !ok {
		return nil, fmt.Errorf("kfunc %s: kernel BTF type is %T, not a function prototype", d.Name, fn.Type)
	}
	if d.Name != KfuncEssentialName(d.Name) {
		// A flavor declares another version of the kfunc, which may take other parameters.
		if proto, err = fitPrototype(proto, d.RetType, d.Params); err != nil {
			return nil, fmt.Errorf("kfunc %s: %w", d.Name, err)
		}
	}
	return proto, nil
}

// KfuncEssentialName returns name without its flavor, the suffix from its last "___", as libbpf matches an extern
// with the kernel's symbol.
func KfuncEssentialName(name string) string {
	if i := strings.LastIndex(name, "___"); i > 0 {
		return name[:i]
	}
	return name
}

// dropContextParam removes TinyGo's closure context parameter, the last, from a declaration's parameter list.
func dropContextParam(params string) string {
	p := strings.TrimSpace(params)
	if p == "ptr" {
		return ""
	}
	if i := strings.LastIndex(p, ","); i >= 0 && strings.TrimSpace(p[i+1:]) == "ptr" {
		return strings.TrimSpace(p[:i])
	}
	return p
}

// declareAttrGroup returns the attribute group number of a declaration, or "" if it has none.
func declareAttrGroup(raw string) string {
	i := strings.LastIndex(raw, ")")
	if i < 0 {
		return ""
	}
	for _, f := range strings.Fields(raw[i+1:]) {
		if strings.HasPrefix(f, "#") {
			return strings.TrimPrefix(f, "#")
		}
	}
	return ""
}

// firstDIFile returns a reference to the module's first DIFile, the scope of the kfuncs' subprograms.
func firstDIFile(m *ir.Module) string {
	for _, mn := range m.MetadataNodes {
		if mn.Kind == "DIFile" {
			return fmt.Sprintf("!%d", mn.ID)
		}
	}
	return ""
}

// diConverter appends debug info metadata describing kernel BTF types, each once.
type diConverter struct {
	m    *ir.Module
	next int
	ids  map[btf.Type]string
}

// add appends a metadata node and returns its reference.
func (c *diConverter) add(format string, args ...any) string {
	ref := fmt.Sprintf("!%d", c.next)
	c.next++
	appendMetaEntryToModule(c.m, ref+" = "+fmt.Sprintf(format, args...))
	return ref
}

// subprogram returns the reference to a DISubprogram declaring function name with prototype proto.
func (c *diConverter) subprogram(name string, proto *btf.FuncProto, file string) (string, error) {
	typ, err := c.subroutine(proto)
	if err != nil {
		return "", err
	}
	return c.add("!DISubprogram(name: %q, scope: %s, file: %s, type: %s, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)",
		name, file, file, typ), nil
}

// subroutine returns the reference to a DISubroutineType of a prototype.
func (c *diConverter) subroutine(proto *btf.FuncProto) (string, error) {
	ret, err := c.typ(proto.Return)
	if err != nil {
		return "", err
	}
	types := []string{ret}
	for _, p := range proto.Params {
		t, err := c.typ(p.Type)
		if err != nil {
			return "", err
		}
		types = append(types, t)
	}
	return c.add("!DISubroutineType(types: !{%s})", strings.Join(types, ", ")), nil
}

// typ returns the reference to debug info describing t: "null" for void, or a node. A struct or union is described
// by its name and size, without members, which libbpf and cilium/ebpf do not compare when they match a kfunc's
// prototype with the kernel's.
func (c *diConverter) typ(t btf.Type) (string, error) {
	if t == nil {
		return "null", nil
	}
	if ref, ok := c.ids[t]; ok {
		return ref, nil
	}
	switch t := t.(type) {
	case *btf.Void:
		return "null", nil
	case *btf.Pointer:
		return c.pointer(t)
	case *btf.Const:
		return c.qualified(t, "DW_TAG_const_type", t.Type)
	case *btf.Volatile:
		return c.qualified(t, "DW_TAG_volatile_type", t.Type)
	case *btf.Restrict:
		return c.qualified(t, "DW_TAG_restrict_type", t.Type)
	case *btf.TypeTag:
		return c.typ(t.Type)
	case *btf.FuncProto:
		return c.subroutine(t)
	}
	ref, err := c.node(t)
	if err != nil {
		return "", err
	}
	c.ids[t] = ref
	return ref, nil
}

// node adds the debug info node describing a type typ does not describe by another type's node, and returns its
// reference.
func (c *diConverter) node(t btf.Type) (string, error) {
	switch t := t.(type) {
	case *btf.Int:
		return c.add("!DIBasicType(name: %q, size: %d, encoding: %s)", t.Name, t.Size*8, intEncoding(t)), nil
	case *btf.Float:
		return c.add("!DIBasicType(name: %q, size: %d, encoding: DW_ATE_float)", t.Name, t.Size*8), nil
	case *btf.Typedef:
		base, err := c.typ(t.Type)
		if err != nil {
			return "", err
		}
		return c.add("!DIDerivedType(tag: DW_TAG_typedef, name: %q, baseType: %s)", t.Name, base), nil
	case *btf.Struct:
		return c.add("!DICompositeType(tag: DW_TAG_structure_type, name: %q, size: %d, elements: !{})", t.Name, t.Size*8), nil
	case *btf.Union:
		return c.add("!DICompositeType(tag: DW_TAG_union_type, name: %q, size: %d, elements: !{})", t.Name, t.Size*8), nil
	case *btf.Fwd:
		tag := "DW_TAG_structure_type"
		if t.Kind == btf.FwdUnion {
			tag = "DW_TAG_union_type"
		}
		return c.add("!DICompositeType(tag: %s, name: %q, flags: DIFlagFwdDecl)", tag, t.Name), nil
	case *btf.Enum:
		return c.enum(t), nil
	case *btf.Array:
		return c.array(t)
	}
	return "", fmt.Errorf("kernel BTF type %v has no debug info equivalent", t)
}

// intEncoding returns the DWARF encoding of an integer type.
func intEncoding(t *btf.Int) string {
	switch {
	case t.Encoding&btf.Bool != 0:
		return "DW_ATE_boolean"
	case t.Encoding&btf.Char != 0 && t.Encoding&btf.Signed != 0:
		return "DW_ATE_signed_char"
	case t.Encoding&btf.Char != 0:
		return "DW_ATE_unsigned_char"
	case t.Encoding&btf.Signed != 0:
		return "DW_ATE_signed"
	}
	return "DW_ATE_unsigned"
}

// pointer returns the reference to a pointer type's debug info. The pointer's node is reserved before its target is
// described, as a struct may point to itself through it.
func (c *diConverter) pointer(t *btf.Pointer) (string, error) {
	ref := fmt.Sprintf("!%d", c.next)
	c.next++
	c.ids[t] = ref
	target, err := c.typ(t.Target)
	if err != nil {
		return "", err
	}
	appendMetaEntryToModule(c.m, fmt.Sprintf("%s = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: %s, size: 64)", ref, target))
	return ref, nil
}

// enum returns the reference to an enum type's debug info, with its enumerators.
func (c *diConverter) enum(t *btf.Enum) string {
	values := make([]string, 0, len(t.Values))
	for _, v := range t.Values {
		values = append(values, c.add("!DIEnumerator(name: %q, value: %s)", v.Name, enumValue(v.Value)))
	}
	return c.add("!DICompositeType(tag: DW_TAG_enumeration_type, name: %q, size: %d, elements: !{%s})",
		t.Name, t.Size*8, strings.Join(values, ", "))
}

// enumValue formats an enumerator's value, which BTF holds as 64 bits, as a signed 64-bit integer.
func enumValue(v uint64) string {
	if v > math.MaxInt64 {
		return "-" + strconv.FormatUint(^v+1, 10)
	}
	return strconv.FormatUint(v, 10)
}

// array returns the reference to an array type's debug info.
func (c *diConverter) array(t *btf.Array) (string, error) {
	elem, err := c.typ(t.Type)
	if err != nil {
		return "", err
	}
	size, err := btf.Sizeof(t)
	if err != nil {
		return "", err
	}
	sub := c.add("!DISubrange(count: %d)", t.Nelems)
	return c.add("!DICompositeType(tag: DW_TAG_array_type, baseType: %s, size: %d, elements: !{%s})", elem, size*8, sub), nil
}

// qualified returns the reference to a qualifier of tag over base, for t.
func (c *diConverter) qualified(t btf.Type, tag string, base btf.Type) (string, error) {
	b, err := c.typ(base)
	if err != nil {
		return "", err
	}
	ref := c.add("!DIDerivedType(tag: %s, baseType: %s)", tag, b)
	c.ids[t] = ref
	return ref, nil
}

// irBTFType returns the BTF type of IR type t: an unsigned integer of each integer's size, and void * for a pointer.
func irBTFType(t string) (btf.Type, error) {
	switch t = strings.Fields(t + " ")[0]; t {
	case "void":
		return &btf.Void{}, nil
	case "ptr":
		return &btf.Pointer{Target: &btf.Void{}}, nil
	case "i1", "i8":
		return &btf.Int{Name: "unsigned char", Size: 1}, nil
	case "i16":
		return &btf.Int{Name: "unsigned short", Size: 2}, nil
	case "i32":
		return &btf.Int{Name: "unsigned int", Size: 4}, nil
	case "i64":
		return &btf.Int{Name: "unsigned long long", Size: 8}, nil
	}
	return nil, fmt.Errorf("IR type %s has no BTF equivalent", t)
}

// irFits reports whether a value of IR type t has BTF type typ: a pointer for ptr, an integer or enum of t's size
// for an integer type, and void for void.
func irFits(t string, typ btf.Type) bool {
	typ = btf.UnderlyingType(typ)
	switch t = strings.Fields(t + " ")[0]; t {
	case "void":
		_, ok := typ.(*btf.Void)
		return ok || typ == nil
	case "ptr":
		_, ok := typ.(*btf.Pointer)
		return ok
	}
	size := map[string]uint32{"i1": 1, "i8": 1, "i16": 2, "i32": 4, "i64": 8}[t]
	switch typ := typ.(type) {
	case *btf.Int:
		return typ.Size == size
	case *btf.Enum:
		return typ.Size == size
	}
	return false
}

// fitPrototype returns a prototype of the IR declaration's result and parameters, each the kernel prototype's type
// in its place where the IR type fits it, and the IR type's own otherwise, for a flavor of a kfunc, which may return
// another type or take other parameters than the kernel's version.
func fitPrototype(kernel *btf.FuncProto, ret, params string) (*btf.FuncProto, error) {
	fit := func(ir string, kernelType btf.Type) (btf.Type, error) {
		if kernelType != nil && irFits(ir, kernelType) {
			return kernelType, nil
		}
		return irBTFType(ir)
	}
	r, err := fit(ret, kernel.Return)
	if err != nil {
		return nil, err
	}
	proto := &btf.FuncProto{Return: r}
	if strings.TrimSpace(params) == "" {
		return proto, nil
	}
	for i, p := range strings.Split(params, ",") {
		var kernelType btf.Type
		name := ""
		if i < len(kernel.Params) {
			kernelType, name = kernel.Params[i].Type, kernel.Params[i].Name
		}
		t, err := fit(strings.TrimSpace(p), kernelType)
		if err != nil {
			return nil, err
		}
		proto.Params = append(proto.Params, btf.FuncParam{Name: name, Type: t})
	}
	return proto, nil
}

// irPrototype returns a prototype for a function of IR return type ret and parameters params.
func irPrototype(ret, params string) (*btf.FuncProto, error) {
	return fitPrototype(&btf.FuncProto{}, ret, params)
}
