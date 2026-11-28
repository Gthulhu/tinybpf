package transform

import (
	"fmt"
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

// rewriteCoreAccessModule converts bpfCore GEP instructions to
// llvm.preserve.struct.access.index calls.
func rewriteCoreAccessModule(m *ir.Module) error {
	coreTypes := make(map[string]bool)
	for _, td := range m.TypeDefs {
		if strings.Contains(td.Name, "bpfCore") && len(td.Fields) > 0 {
			coreTypes[td.Name] = true
		}
	}
	if len(coreTypes) == 0 {
		return nil
	}

	typeMeta := findCoreTypeMetaFromAST(m, coreTypes)

	var errs []error
	modified := false
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			for _, inst := range block.Instructions {
				ok, err := rewriteCoreGEPInst(inst, fn, coreTypes, typeMeta)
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

// rewriteCoreGEPInst rewrites a single bpfCore GEP instruction to a preserve_struct_access_index call.
func rewriteCoreGEPInst(inst *ir.Instruction, fn *ir.Function, coreTypes map[string]bool, typeMeta map[string]int) (bool, error) {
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

	if !strings.Contains(inst.GEP.BaseType, "bpfCore") {
		return false, nil
	}
	typeName := inst.GEP.BaseType
	if !coreTypes[typeName] {
		return false, nil
	}

	// Extract the field index from the last GEP index (e.g. "i32 1" -> "1")
	if len(inst.GEP.Indices) < 2 {
		return false, fmt.Errorf("getelementptr on bpfCore type has too few indices: %s",
			strings.TrimSpace(inst.Raw))
	}
	lastIdx := inst.GEP.Indices[len(inst.GEP.Indices)-1]
	idxParts := strings.Fields(lastIdx)
	gepIndex := idxParts[len(idxParts)-1]

	metaID, ok := typeMeta[typeName]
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
		Args:    formatPreserveAccessIndexArgs(typeName, base, gepIndex, gepIndex),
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
