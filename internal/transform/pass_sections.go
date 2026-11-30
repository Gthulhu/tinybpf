package transform

import (
	"fmt"
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// sectionsPassModule assigns ELF sections to globals and program functions in a single pass.
func sectionsPassModule(m *ir.Module, sections map[string]string) error {
	if err := externVarsModule(m); err != nil {
		return err
	}
	assignDataSectionsModule(m)
	assignProgramSectionsModule(m, sections)
	return exportUserGlobalsModule(m)
}

// exportUserGlobalsModule gives main-package variables external linkage and unprefixed names so loaders can set them.
func exportUserGlobalsModule(m *ir.Module) error {
	metaByID := metadataByID(m)
	var renames []mapRename
	for _, g := range m.Globals {
		if !isUserVariable(g) {
			continue
		}
		name := strings.TrimPrefix(g.Name, "main.")
		g.Linkage = strings.Replace(g.Linkage, "internal ", "", 1)
		g.Modified = true
		renames = append(renames, mapRename{oldRef: "@" + g.Name, newRef: "@" + name})
		gv, err := globalVarDI(g, metaByID)
		if err != nil {
			return fmt.Errorf("global %s: %w", g.Name, err)
		}
		if gv != nil {
			gv.SetString("name", name)
			if _, ok := gv.Fields["linkageName"]; ok {
				gv.SetString("linkageName", name)
			}
			if g.Section != structOpsSection {
				nameStructAsC(gv, metaByID)
			}
		}
	}
	applyRenames(m, renames)
	return nil
}

// nameStructAsC gives the variable gv describes, when its type is a struct type of package main, the type of a C
// struct named after it in snake case, such as struct user_exit_info for a main.userExitInfo, where TinyGo gives it
// a typedef of an unnamed struct. bpftool's skeletons declare each variable with its type's name, and a C loader
// defines the struct of that name.
func nameStructAsC(gv *ir.MetadataNode, byID map[int]*ir.MetadataNode) {
	td := byID[parseMetaID(gv.Fields["type"])]
	if td == nil || td.Kind != "DIDerivedType" || td.Fields["tag"] != "DW_TAG_typedef" {
		return
	}
	goName, ok := strings.CutPrefix(td.Fields["name"], "main.")
	if !ok || !reIdentifier.MatchString(goName) {
		return
	}
	comp := byID[parseMetaID(td.Fields["baseType"])]
	if comp == nil || comp.Kind != "DICompositeType" || comp.Fields["tag"] != "DW_TAG_structure_type" ||
		comp.Fields["name"] != "" {
		return
	}
	comp.SetString("name", camelToSnake(goName))
	gv.SetValue("type", fmt.Sprintf("!%d", comp.ID))
}

// isUserVariable reports whether g is a main-package variable placed in a data or struct_ops section: .data, .bss,
// or .rodata, or a section of its own under one, such as .data.dump, which a //go:section directive names and
// libbpf and cilium/ebpf load as a map of its own.
func isUserVariable(g *ir.Global) bool {
	if !strings.HasPrefix(g.Name, "main.") || strings.Contains(g.Linkage, "constant") ||
		strings.Contains(g.Linkage, "unnamed_addr") || !strings.HasSuffix(g.Linkage, "global") {
		return false
	}
	return isDataSection(g.Section) || g.Section == structOpsSection
}

// isDataSection reports whether section is .data, .bss, or .rodata, or a section under one, such as .data.dump.
func isDataSection(section string) bool {
	for _, s := range []string{".data", ".bss", ".rodata"} {
		if section == s || strings.HasPrefix(section, s+".") {
			return true
		}
	}
	return false
}

// assignDataSectionsModule assigns .data, .bss, or .rodata sections to globals that lack one.
func assignDataSectionsModule(m *ir.Module) {
	for _, g := range m.Globals {
		if g.Section != "" {
			continue
		}
		if isRuntimeGlobal(g.Name) {
			continue
		}
		raw := g.Raw
		if isMapDefRef(raw) || isTypedMapRef(raw) {
			continue
		}
		section := classifyGlobalSectionFromAST(g)
		if section != "" {
			g.Section = section
			g.Modified = true
		}
	}
}

// classifyGlobalSectionFromAST returns the ELF section name for a global based on its linkage and initializer, as
// llc places globals without a section: constants in .rodata, then zero-initialized globals, such as TinyGo's
// `global i32 0` for a Go variable without a value, in .bss, and the rest in .data.
func classifyGlobalSectionFromAST(g *ir.Global) string {
	if strings.HasPrefix(g.Linkage, "external") || strings.HasPrefix(g.Linkage, "extern_weak") {
		return "" // a declaration of a global defined elsewhere, which has no data
	}
	if strings.Contains(g.Linkage, "constant") {
		return ".rodata"
	}
	if isZeroInitializer(g.Initializer) {
		return ".bss"
	}
	if strings.Contains(g.Linkage, "global") || g.Initializer != "" {
		return ".data"
	}
	return ""
}

// zeroInitializers are the initializers of a zero value of a scalar type, or of any type.
var zeroInitializers = map[string]bool{
	"zeroinitializer": true, "0": true, "null": true, "false": true, "undef": true, "poison": true,
	"0.0": true, "0.000000e+00": true,
}

// isZeroInitializer reports whether a global's initializer is a zero value, which llc places in .bss.
func isZeroInitializer(init string) bool {
	return zeroInitializers[strings.TrimSpace(init)]
}

// assignProgramSectionsModule adds ELF section attributes to function definitions and map globals.
func assignProgramSectionsModule(m *ir.Module, sections map[string]string) {
	for i := range m.Entries {
		e := &m.Entries[i]
		if e.Removed {
			continue
		}
		if e.Kind == ir.TopFunction && e.Function != nil && !e.Function.Removed {
			fn := e.Function
			sec := ""
			if sections != nil {
				sec = sections[fn.Name]
			}
			if sec == "" {
				sec = fn.Name
			}
			if fn.Section == "" {
				fn.Section = sec
				fn.Modified = true
			}
		}
		if e.Kind == ir.TopGlobal && e.Global != nil && (isMapDefRef(e.Raw) || isTypedMapRef(e.Raw)) {
			g := e.Global
			g.Linkage = strings.Replace(g.Linkage, "internal ", "", 1)
			if g.Section == "" {
				g.Section = ".maps"
			}
			g.Modified = true
		}
	}
}
