package transform

import (
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// camelToSnake converts "TaskStruct" to "task_struct".
func camelToSnake(s string) string {
	var b strings.Builder
	b.Grow(len(s) + 4)
	for i, c := range s {
		if c >= 'A' && c <= 'Z' {
			if i > 0 {
				b.WriteByte('_')
			}
			b.WriteRune(c + 'a' - 'A')
		} else {
			b.WriteRune(c)
		}
	}
	return b.String()
}

// kernelTypeName converts a bpfCore type name such as "main.bpfCoreTaskStruct" to "task_struct".
func kernelTypeName(name string) string {
	if i := strings.Index(name, "bpfCore"); i >= 0 {
		name = name[i+len("bpfCore"):]
	}
	return camelToSnake(name)
}

// sanitizeCoreFieldNamesModule renames bpfCore struct types and their members to kernel-style snake_case.
func sanitizeCoreFieldNamesModule(m *ir.Module) {
	byID := metadataByID(m)
	for _, mn := range m.MetadataNodes {
		name := mn.Fields["name"]
		if mn.Kind != "DICompositeType" || mn.Fields["tag"] != "DW_TAG_structure_type" ||
			!strings.Contains(name, "bpfCore") || kernelTypeName(name) == "" {
			continue
		}
		mn.SetString("name", kernelTypeName(name))
		for _, id := range resolveMetaRefsFromAST(mn.Fields["elements"], byID) {
			if member := byID[id]; member != nil && member.Fields["tag"] == "DW_TAG_member" {
				member.SetString("name", camelToSnake(member.Fields["name"]))
			}
		}
	}
}
