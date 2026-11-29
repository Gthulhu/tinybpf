package transform

import (
	"fmt"
	"strings"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
)

// structOpsSection is the section of struct_ops maps that are attached through a BPF link, as libbpf's
// SEC(".struct_ops.link") places them; cilium/ebpf loads no other kind.
const structOpsSection = ".struct_ops.link"

// structOpsCallee is the function a program's main calls to declare a struct_ops map.
var structOpsCallee = ir.QuoteIdent(bpfPackage + ".StructOps")

// structOpsModule places each variable whose address is passed to bpf.StructOps in the .struct_ops.link section,
// and removes the calls. TinyGo emits a package-level variable only if code takes its address, which no BPF program
// does for a struct_ops map, so main, which tinybpf discards, declares it with the call. The variable's debug type
// is pointed past its typedef to the struct, which libbpf and cilium/ebpf match with the kernel's by name.
func structOpsModule(m *ir.Module) error {
	globals := make(map[string]*ir.Global, len(m.Globals))
	for _, g := range m.Globals {
		globals["@"+ir.QuoteIdent(g.Name)] = g
	}
	metaByID := metadataByID(m)
	var errs []error
	for _, fn := range m.Functions {
		if fn.Removed {
			continue
		}
		ir.EnsureBlocks(fn)
		for _, block := range fn.Blocks {
			kept := block.Instructions[:0]
			for _, inst := range block.Instructions {
				if inst.Kind != ir.InstCall || inst.Call == nil || inst.Call.Callee != "@"+structOpsCallee {
					kept = append(kept, inst)
					continue
				}
				fn.Modified = true
				var g *ir.Global
				if fields := strings.Fields(firstCommaArg(inst.Call.Args)); len(fields) == 2 && fields[0] == "ptr" {
					g = globals[fields[1]]
				}
				if g == nil {
					errs = append(errs, fmt.Errorf("%s: bpf.StructOps takes the address of a package-level variable, got %q",
						fn.Name, strings.TrimSpace(inst.Call.Args)))
					continue
				}
				g.Section = structOpsSection
				g.Modified = true
				if err := pointVarAtStruct(g, metaByID); err != nil {
					errs = append(errs, fmt.Errorf("struct_ops variable %s: %w", g.Name, err))
				}
			}
			block.Instructions = kept
		}
	}
	return diag.WrapErrors(diag.StageTransform, "struct-ops", errs,
		"pass bpf.StructOps the address of a package-level variable of a bpfCore struct type")
}

// pointVarAtStruct sets the type of g's DIGlobalVariable to the struct its typedef names, as a C struct_ops variable
// has.
func pointVarAtStruct(g *ir.Global, metaByID map[int]*ir.MetadataNode) error {
	gv, err := globalVarDI(g, metaByID)
	if err != nil || gv == nil {
		return err
	}
	typ := metaByID[parseMetaID(gv.Fields["type"])]
	if typ != nil && typ.Kind == "DIDerivedType" && typ.Fields["tag"] == "DW_TAG_typedef" {
		typ = metaByID[parseMetaID(typ.Fields["baseType"])]
		if typ != nil {
			gv.SetValue("type", fmt.Sprintf("!%d", typ.ID))
		}
	}
	if typ == nil || typ.Kind != "DICompositeType" || typ.Fields["tag"] != "DW_TAG_structure_type" {
		return fmt.Errorf("its type is not a struct")
	}
	return nil
}

// hasStructOps reports whether m declares a struct_ops map, which an object can hold without any program.
func hasStructOps(m *ir.Module) bool {
	for _, g := range m.Globals {
		if g.Section == structOpsSection {
			return true
		}
	}
	return false
}
