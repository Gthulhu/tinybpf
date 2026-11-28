package transform

import (
	"fmt"
	"regexp"
	"strconv"
	"strings"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// extractDBG pulls a !dbg !N reference from trailing GEP text.
func extractDBG(s string) string {
	idx := strings.Index(s, "!dbg ")
	if idx < 0 {
		return ""
	}
	end := idx + 5
	for end < len(s) && (s[end] == '!' || (s[end] >= '0' && s[end] <= '9')) {
		end++
	}
	return s[idx:end]
}

// coreAccessContext holds what is needed to recognize bpfCore field accesses in a module.
type coreAccessContext struct {
	coreTypes map[string]bool          // IR struct types named bpfCore*
	irFields  map[string][]string      // IR struct type name -> field types
	typeMeta  map[string]int           // bpfCore type name -> struct DI node ID
	byID      map[int]*ir.MetadataNode // metadata nodes by ID
}

// reDbgValuePtr matches a debug record describing a pointer SSA value: #dbg_value(ptr %x, !N, ...).
var reDbgValuePtr = regexp.MustCompile(`^#dbg_value\(ptr (%[^,\s]+), !(\d+),`)

// rewriteCoreAccessModule converts bpfCore GEP instructions to
// llvm.preserve.struct.access.index calls.
func rewriteCoreAccessModule(m *ir.Module) error {
	ctx := &coreAccessContext{
		coreTypes: make(map[string]bool),
		irFields:  make(map[string][]string, len(m.TypeDefs)),
		typeMeta:  findCoreTypeMetaFromAST(m),
		byID:      metadataByID(m),
	}
	for _, td := range m.TypeDefs {
		ctx.irFields[td.Name] = td.Fields
		if strings.Contains(td.Name, "bpfCore") && len(td.Fields) > 0 {
			ctx.coreTypes[td.Name] = true
		}
	}
	if len(ctx.coreTypes) == 0 && len(ctx.typeMeta) == 0 {
		return nil
	}

	var errs []error
	modified := false
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		ir.EnsureBlocks(fn)
		bases := coreBaseTypes(fn, ctx.byID)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				ok, err := rewriteCoreGEPInst(inst, fn, bases, ctx)
				if err != nil {
					errs = append(errs, err)
				}
				if ok {
					modified = true
				}
			}
		}
	}

	if err := diag.WrapErrors(diag.StageTransform, "core-access", errs,
		"check that bpfCore GEP instructions match the expected pattern"); err != nil {
		return err
	}

	if !modified {
		return nil
	}

	addIntrinsicDeclToModule(m, "llvm.preserve.struct.access.index", coreIntrinsicDecl)
	return nil
}

// coreBaseTypes maps SSA values that debug records describe as pointers to bpfCore structs to that bpfCore type name.
func coreBaseTypes(fn *ir.Function, byID map[int]*ir.MetadataNode) map[string]string {
	bases := make(map[string]string)
	for _, block := range fn.Blocks {
		for _, inst := range block.Instructions {
			mat := reDbgValuePtr.FindStringSubmatch(strings.TrimSpace(inst.Raw))
			if mat == nil {
				continue
			}
			v := byID[parseMetaID("!"+mat[2])]
			if v == nil || v.Kind != "DILocalVariable" {
				continue
			}
			ptr := byID[parseMetaID(v.Fields["type"])]
			if ptr == nil || ptr.Fields["tag"] != "DW_TAG_pointer_type" {
				continue
			}
			if pointee := byID[parseMetaID(ptr.Fields["baseType"])]; pointee != nil &&
				strings.Contains(pointee.Fields["name"], "bpfCore") {
				bases[mat[1]] = "%" + pointee.Fields["name"]
			}
		}
	}
	return bases
}

// sameCoreLayout reports whether an IR struct's field sizes match the members of a bpfCore struct's DI node.
func sameCoreLayout(fields []string, compID int, byID map[int]*ir.MetadataNode) bool {
	comp := byID[compID]
	if comp == nil {
		return false
	}
	members := resolveMetaRefsFromAST(comp.Fields["elements"], byID)
	if len(members) == 0 || len(members) != len(fields) {
		return false
	}
	for i, id := range members {
		size, err := irTypeSize(fields[i])
		if err != nil || byID[id] == nil || byID[id].Fields["size"] != strconv.Itoa(size*8) {
			return false
		}
	}
	return true
}

// coreAccessType returns the bpfCore type a GEP accesses: by its IR type name, or, when TinyGo merged the
// type with another of the same layout, by the debug type of its base pointer.
func coreAccessType(inst *ir.Instruction, bases map[string]string, ctx *coreAccessContext) string {
	gep := inst.GEP
	if ctx.coreTypes[gep.BaseType] {
		return gep.BaseType
	}
	typeName, ok := bases[gep.Base]
	if !ok || len(gep.Indices) != 2 || gep.Indices[0] != "i32 0" || !strings.HasPrefix(gep.Indices[1], "i32 ") {
		return ""
	}
	if metaID, ok := ctx.typeMeta[typeName]; ok && sameCoreLayout(ctx.irFields[gep.BaseType], metaID, ctx.byID) {
		return typeName
	}
	return ""
}

// rewriteCoreGEPInst rewrites a single bpfCore GEP instruction to a preserve_struct_access_index call.
func rewriteCoreGEPInst(inst *ir.Instruction, fn *ir.Function, bases map[string]string, ctx *coreAccessContext) (bool, error) {
	if inst.Kind != ir.InstGEP || inst.GEP == nil {
		// Check for unparsed GEPs on bpfCore types
		if inst.Kind == ir.InstOther &&
			strings.Contains(inst.Raw, "getelementptr") &&
			strings.Contains(inst.Raw, "bpfCore") {
			return false, fmt.Errorf("getelementptr on bpfCore type does not match expected GEP pattern: %s",
				strings.TrimSpace(inst.Raw))
		}
		return false, nil
	}

	typeName := coreAccessType(inst, bases, ctx)
	if typeName == "" {
		return false, nil
	}
	elementType := inst.GEP.BaseType

	// Extract the field index from the last GEP index (e.g. "i32 1" -> "1")
	if len(inst.GEP.Indices) < 2 {
		return false, fmt.Errorf("getelementptr on bpfCore type has too few indices: %s",
			strings.TrimSpace(inst.Raw))
	}
	lastIdx := inst.GEP.Indices[len(inst.GEP.Indices)-1]
	idxParts := strings.Fields(lastIdx)
	gepIndex := idxParts[len(idxParts)-1]

	metaID, ok := ctx.typeMeta[typeName]
	if !ok {
		return false, fmt.Errorf("access to %s has no debug type information; read kernel structs through a "+
			"typed pointer variable, e.g. t := (*%s)(ptr); bpfProbeReadKernel(unsafe.Pointer(&dst), size, unsafe.Pointer(&t.Field)): %s",
			strings.TrimPrefix(typeName, "%main."), strings.TrimPrefix(typeName, "%main."), strings.TrimSpace(inst.Raw))
	}
	base := inst.GEP.Base

	// Convert GEP to a call instruction
	inst.Kind = ir.InstCall
	inst.Call = &ir.CallInst{
		RetType: "ptr",
		Callee:  coreIntrinsicName,
		Args:    formatPreserveAccessIndexArgs(elementType, base, gepIndex, gepIndex),
	}
	inst.GEP = nil
	inst.Metadata = append(inst.Metadata, ir.MetaAttach{
		Key: "llvm.preserve.access.index", Value: fmt.Sprintf("!%d", metaID),
	})
	// Preserve existing !dbg metadata
	inst.Modified = true
	fn.Modified = true
	return true, nil
}
