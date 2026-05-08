package transform

import (
	"strconv"
	"strings"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

// parseLeadingInt extracts a leading integer from s (digits followed by non-digits), returning -1 on failure.
func parseLeadingInt(s string) int {
	if len(s) == 0 {
		return -1
	}
	end := 0
	for end < len(s) && s[end] >= '0' && s[end] <= '9' {
		end++
	}
	if end == 0 || end == len(s) {
		return -1
	}
	n, err := strconv.Atoi(s[:end])
	if err != nil {
		return -1
	}
	return n
}

// isMemberMeta reports whether a trimmed metadata line is a DW_TAG_member DIDerivedType.
func isMemberMeta(trimmed string) bool {
	return strings.Contains(trimmed, "DIDerivedType") && strings.Contains(trimmed, "DW_TAG_member")
}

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

// renameCoreType converts a bpfCore struct type name to a kernel-style snake_case name.
func renameCoreType(line string) string {
	name, start, end, ok := extractQuotedName(line)
	if !ok {
		return line
	}
	if i := strings.Index(name, "bpfCore"); i >= 0 {
		name = name[i+len("bpfCore"):]
	}
	if name == "" {
		return line
	}
	return line[:start] + camelToSnake(name) + line[end:]
}

// renameCoreField converts a Go CamelCase field name to kernel-style snake_case.
func renameCoreField(line string) string {
	name, start, end, ok := extractQuotedName(line)
	if !ok {
		return line
	}
	return line[:start] + camelToSnake(name) + line[end:]
}

// sanitizeCoreFieldNamesModule converts bpfCore type and field names from CamelCase to snake_case.
func sanitizeCoreFieldNamesModule(m *ir.Module) {
	coreMetaIDs := collectCoreStructMetaIDs(m)
	if len(coreMetaIDs) == 0 {
		return
	}
	coreMemberIDs := collectCoreMemberIDs(m)

	for i := range m.Entries {
		e := &m.Entries[i]
		if e.Removed || e.Kind != ir.TopMetadata {
			continue
		}
		trimmed := strings.TrimSpace(e.Raw)
		id := parseMetaID(trimmed)
		if id < 0 {
			continue
		}
		if coreMetaIDs[id] {
			e.Raw = renameCoreType(e.Raw)
		} else if coreMemberIDs[id] && isMemberMeta(trimmed) {
			e.Raw = renameCoreField(e.Raw)
		}
	}
}

// collectCoreStructMetaIDs returns the metadata IDs of bpfCore struct type entries.
func collectCoreStructMetaIDs(m *ir.Module) map[int]bool {
	ids := make(map[int]bool)
	for _, e := range m.Entries {
		if e.Removed || e.Kind != ir.TopMetadata {
			continue
		}
		trimmed := strings.TrimSpace(e.Raw)
		if isBpfCoreStructMeta(trimmed) {
			if id := parseMetaID(trimmed); id >= 0 {
				ids[id] = true
			}
		}
	}
	return ids
}

// collectCoreMemberIDs returns the metadata IDs referenced by bpfCore struct type entries.
func collectCoreMemberIDs(m *ir.Module) map[int]bool {
	ids := make(map[int]bool)
	for _, e := range m.Entries {
		if e.Removed || e.Kind != ir.TopMetadata {
			continue
		}
		trimmed := strings.TrimSpace(e.Raw)
		if !isBpfCoreStructMeta(trimmed) {
			continue
		}
		for _, seg := range strings.Split(trimmed, "!") {
			seg = strings.TrimSpace(seg)
			if n := parseLeadingInt(seg); n >= 0 {
				ids[n] = true
			}
		}
	}
	return ids
}
