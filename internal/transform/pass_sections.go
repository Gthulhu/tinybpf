package transform

import (
	"fmt"
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// sectionsPassModule assigns ELF sections to globals and program functions in a single pass.
func sectionsPassModule(m *ir.Module, sections map[string]string) error {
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
		}
	}
	applyRenames(m, renames)
	return nil
}

// isUserVariable reports whether g is a main-package variable placed in a data section.
func isUserVariable(g *ir.Global) bool {
	if !strings.HasPrefix(g.Name, "main.") || strings.Contains(g.Linkage, "constant") ||
		strings.Contains(g.Linkage, "unnamed_addr") || !strings.HasSuffix(g.Linkage, "global") {
		return false
	}
	return g.Section == ".data" || g.Section == ".bss" || g.Section == ".rodata"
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
		if strings.Contains(raw, "%main.bpfMapDef") {
			continue
		}
		section := classifyGlobalSectionFromAST(g)
		if section != "" {
			g.Section = section
			g.Modified = true
		}
	}
}

// classifyGlobalSectionFromAST returns the ELF section name for a global based on its linkage.
func classifyGlobalSectionFromAST(g *ir.Global) string {
	if g.Initializer == "zeroinitializer" {
		return ".bss"
	}
	if strings.Contains(g.Linkage, "constant") {
		return ".rodata"
	}
	if strings.Contains(g.Linkage, "global") || g.Initializer != "" {
		return ".data"
	}
	return ""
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
		if e.Kind == ir.TopGlobal && e.Global != nil && strings.Contains(e.Raw, "bpfMapDef") {
			g := e.Global
			g.Linkage = strings.Replace(g.Linkage, "internal ", "", 1)
			if g.Section == "" {
				g.Section = ".maps"
			}
			g.Modified = true
		}
	}
}
