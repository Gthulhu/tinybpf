package transform

import (
	"fmt"
	"regexp"
	"strings"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// typedMapTypePattern matches the IR type of a typed map definition: an instantiation of the bpf package's MapOf or
// of a program's own bpfMapOf. TinyGo may name the LLVM type of one instantiation after another of the same layout,
// so the key and value types come from the variable's debug info, not from the IR type name.
var typedMapTypePattern = `%"(?:` + regexp.QuoteMeta(bpfPackage) + `\.MapOf|[\w.]*bpfMapOf)\[[^"]*\]"`

// reTypedMapGlobal matches a typed map global, capturing its name and its initializer.
var reTypedMapGlobal = regexp.MustCompile(
	`^@([\w.]+)\s*=\s*(?:global|internal global)\s+` + typedMapTypePattern + `\s*(\{.*?\}|zeroinitializer)`)

// isTypedMapRef reports whether IR text refers to a typed map definition type.
func isTypedMapRef(s string) bool {
	return strings.Contains(s, bpfPackage+".MapOf[") || strings.Contains(s, "bpfMapOf[")
}

// typedMapFields lists the integer fields of MapOf, in order, and their libbpf names.
var typedMapFields = []mapFieldInfo{
	{"Type", "type"},
	{"MaxEntries", "max_entries"},
	{"MapFlags", "map_flags"},
	{"Pinning", "pinning"},
}

// kptrPrefix names a struct type a pointer to which, in a map value, is a referenced kernel pointer, C's __kptr.
const kptrPrefix = "bpfKptr"

// rewriteTypedMapsModule converts each MapOf global to a libbpf map definition whose key and value members point to
// the key and value types, as C's __type(key, K) and __type(value, V) do, and lays the value types out for the
// kernel: struct members of bpfCore types point to the struct the kernel matches by name, such as struct bpf_timer,
// and pointers to bpfKptr types become referenced kernel pointers, tagged "kptr".
func rewriteTypedMapsModule(m *ir.Module) error {
	metaByID := metadataByID(m)
	next := findMaxMetaIDFromModule(m) + 1
	intTypeID := -1
	fixer := &mapTypeFixer{m: m, byID: metaByID, next: &next, done: map[int]bool{}, kptrs: map[int]int{}}
	var errs []error
	for i := range m.Entries {
		e := &m.Entries[i]
		if e.Removed || e.Kind != ir.TopGlobal || e.Global == nil {
			continue
		}
		mat := reTypedMapGlobal.FindStringSubmatch(strings.TrimSpace(e.Raw))
		if mat == nil {
			continue
		}
		name := mat[1]
		values, err := parseTypedMapInitializer(mat[2])
		if err != nil {
			errs = append(errs, fmt.Errorf("map %q: %w", name, err))
			continue
		}
		keyPtr, valuePtr, err := typedMapKeyValue(e.Global, metaByID)
		if err != nil {
			errs = append(errs, fmt.Errorf("map %q: %w", name, err))
			continue
		}
		fixer.fixPointee(keyPtr)
		fixer.fixPointee(valuePtr)
		if intTypeID < 0 {
			intTypeID = next
			next++
			appendMetaEntryToModule(m,
				fmt.Sprintf("!%d = !DIBasicType(name: \"int\", size: 32, encoding: DW_ATE_signed)", intTypeID))
		}
		structID := emitTypedMapDefStruct(m, &next, intTypeID, values, keyPtr, valuePtr)
		if err := repointMapVarType(e.Global, metaByID, structID); err != nil {
			errs = append(errs, fmt.Errorf("map %q: %w", name, err))
		}
		ptrs := strings.TrimSuffix(strings.Repeat("ptr, ", structMemberCount(values)), ", ")
		e.Global.Type = "{ " + ptrs + " }"
		e.Global.Initializer = "zeroinitializer"
		if e.Global.Align < 8 {
			e.Global.Align = 8
		}
		e.Global.Modified = true
	}
	return diag.WrapErrors(diag.StageTransform, "map-btf", errs,
		"declare typed maps as package-level bpf.MapOf[K, V] variables with constant fields")
}

// parseTypedMapInitializer returns the integer fields of a MapOf initializer, in typedMapFields order.
func parseTypedMapInitializer(init string) ([]int, error) {
	values := make([]int, len(typedMapFields))
	if init == "zeroinitializer" {
		return values, nil
	}
	elems := splitAggregate(strings.TrimSpace(init[1 : len(init)-1]))
	if len(elems) != len(typedMapFields)+2 {
		return nil, fmt.Errorf("initializer %s has %d fields, want %d", init, len(elems), len(typedMapFields)+2)
	}
	for i := range typedMapFields {
		vals := parseI32Initializer(elems[i])
		if len(vals) != 1 {
			return nil, fmt.Errorf("field %s is %q, not a constant", typedMapFields[i].goName, elems[i])
		}
		values[i] = vals[0]
	}
	return values, nil
}

// typedMapKeyValue returns the debug types of the key and value members of a MapOf global: pointers to K and V.
func typedMapKeyValue(g *ir.Global, byID map[int]*ir.MetadataNode) (keyPtr, valuePtr int, err error) {
	gv, err := globalVarDI(g, byID)
	if err != nil {
		return 0, 0, err
	}
	if gv == nil {
		return 0, 0, fmt.Errorf("no debug info; typed maps take their key and value types from it")
	}
	comp := resolveTypedefs(byID[parseMetaID(gv.Fields["type"])], byID)
	if comp == nil || comp.Kind != "DICompositeType" {
		return 0, 0, fmt.Errorf("its debug type is not a struct")
	}
	keyPtr, valuePtr = -1, -1
	for _, mn := range structMembers(comp, byID) {
		switch mn.Fields["name"] {
		case "key":
			keyPtr = parseMetaID(mn.Fields["baseType"])
		case "value":
			valuePtr = parseMetaID(mn.Fields["baseType"])
		}
	}
	if keyPtr < 0 || valuePtr < 0 {
		return 0, 0, fmt.Errorf("its debug type has no key and value members")
	}
	return keyPtr, valuePtr, nil
}

// structMemberCount returns the number of members of a typed map's definition struct: type, max_entries, key,
// value, and map_flags and pinning when set.
func structMemberCount(values []int) int {
	n := 4
	for _, v := range values[2:] {
		if v != 0 {
			n++
		}
	}
	return n
}

// emitTypedMapDefStruct appends a libbpf map definition struct with key and value members of the given pointer
// types and returns its ID.
func emitTypedMapDefStruct(m *ir.Module, next *int, intTypeID int, values []int, keyPtr, valuePtr int) int {
	var members []string
	member := func(name string, baseType int) {
		id := *next
		*next++
		appendMetaEntryToModule(m, fmt.Sprintf(
			"!%d = !DIDerivedType(tag: DW_TAG_member, name: \"%s\", baseType: !%d, size: 64, offset: %d)",
			id, name, baseType, len(members)*64))
		members = append(members, fmt.Sprintf("!%d", id))
	}
	uintMember := func(name string, value int) {
		subrange, array, ptr := *next, *next+1, *next+2
		*next += 3
		appendMetaEntryToModule(m, fmt.Sprintf("!%d = !DISubrange(count: %d)", subrange, value))
		appendMetaEntryToModule(m, fmt.Sprintf(
			"!%d = !DICompositeType(tag: DW_TAG_array_type, baseType: !%d, elements: !{!%d})", array, intTypeID, subrange))
		appendMetaEntryToModule(m, fmt.Sprintf(
			"!%d = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !%d, size: 64)", ptr, array))
		member(name, ptr)
	}
	uintMember("type", values[0])
	member("key", keyPtr)
	member("value", valuePtr)
	uintMember("max_entries", values[1])
	for i, f := range typedMapFields[2:] {
		if values[2+i] != 0 {
			uintMember(f.cName, values[2+i])
		}
	}
	elems, structID := *next, *next+1
	*next += 2
	appendMetaEntryToModule(m, fmt.Sprintf("!%d = !{%s}", elems, strings.Join(members, ", ")))
	appendMetaEntryToModule(m, fmt.Sprintf(
		"!%d = !DICompositeType(tag: DW_TAG_structure_type, size: %d, elements: !%d)", structID, len(members)*64, elems))
	return structID
}

// mapTypeFixer lays out the key and value types of typed maps for the kernel.
type mapTypeFixer struct {
	m     *ir.Module
	byID  map[int]*ir.MetadataNode
	next  *int
	done  map[int]bool
	kptrs map[int]int // a bpfKptr type's debug node to its tagged pointer
}

// fixPointee fixes the type pointer type ptrID points to.
func (f *mapTypeFixer) fixPointee(ptrID int) {
	if ptr := f.byID[ptrID]; ptr != nil {
		f.fixType(parseMetaID(ptr.Fields["baseType"]))
	}
}

// fixType fixes the members of the struct, or the elements of the array, that type id names.
func (f *mapTypeFixer) fixType(id int) {
	t := resolveTypedefs(f.byID[id], f.byID)
	if t == nil || t.Kind != "DICompositeType" || f.done[t.ID] {
		return
	}
	f.done[t.ID] = true
	if t.Fields["tag"] == "DW_TAG_array_type" {
		f.fixType(parseMetaID(t.Fields["baseType"]))
		return
	}
	for _, mn := range structMembers(t, f.byID) {
		base := f.byID[parseMetaID(mn.Fields["baseType"])]
		if base == nil {
			continue
		}
		if base.Kind == "DIDerivedType" && base.Fields["tag"] == "DW_TAG_pointer_type" {
			if tagged := f.kptr(base); tagged >= 0 {
				mn.SetValue("baseType", fmt.Sprintf("!%d", tagged))
			}
			continue
		}
		if strings.Contains(base.Fields["name"], "bpfCore") {
			if comp := resolveTypedefs(base, f.byID); comp != nil && comp.Kind == "DICompositeType" {
				mn.SetValue("baseType", fmt.Sprintf("!%d", comp.ID))
			}
		}
		f.fixType(base.ID)
	}
}

// kptr returns the ID of a "kptr"-tagged pointer to the kernel struct a pointer to a bpfKptr type names, or -1 for
// any other pointer.
func (f *mapTypeFixer) kptr(ptr *ir.MetadataNode) int {
	pointee := f.byID[parseMetaID(ptr.Fields["baseType"])]
	if pointee == nil {
		return -1
	}
	name := pointee.Fields["name"]
	i := strings.Index(name, kptrPrefix)
	if i < 0 {
		return -1
	}
	if id, ok := f.kptrs[pointee.ID]; ok {
		return id
	}
	// A struct of its own, named for the kernel's: TinyGo shares one debug node between Go types of one layout,
	// such as every empty struct.
	comp, tag, tags, tagged := *f.next, *f.next+1, *f.next+2, *f.next+3
	*f.next += 4
	appendMetaEntryToModule(f.m, fmt.Sprintf(
		"!%d = !DICompositeType(tag: DW_TAG_structure_type, name: \"%s\", elements: !{})",
		comp, camelToSnake(name[i+len(kptrPrefix):])))
	appendMetaEntryToModule(f.m, fmt.Sprintf(`!%d = !{!"btf_type_tag", !"kptr"}`, tag))
	appendMetaEntryToModule(f.m, fmt.Sprintf("!%d = !{!%d}", tags, tag))
	appendMetaEntryToModule(f.m, fmt.Sprintf(
		"!%d = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !%d, size: 64, annotations: !%d)", tagged, comp, tags))
	f.kptrs[pointee.ID] = tagged
	return tagged
}
