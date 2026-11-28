package transform

import (
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// camelToSnake converts a Go name to kernel snake_case, such as "TaskStruct" to "task_struct", treating a run of
// capitals as one word, so "RealParentPID" becomes "real_parent_pid".
func camelToSnake(s string) string {
	var b strings.Builder
	b.Grow(len(s) + 4)
	for i := range len(s) {
		c := s[i]
		if c < 'A' || c > 'Z' {
			b.WriteByte(c)
			continue
		}
		if i > 0 && s[i-1] != '_' {
			prevUpper := s[i-1] >= 'A' && s[i-1] <= 'Z'
			nextLower := i+1 < len(s) && s[i+1] >= 'a' && s[i+1] <= 'z'
			if !prevUpper || nextLower {
				b.WriteByte('_')
			}
		}
		b.WriteByte(c + 'a' - 'A')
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
