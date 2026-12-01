package transform

import (
	"maps"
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

// sanitizeCoreFieldNamesModule renames bpfCore struct types and their members to kernel-style snake_case, and makes
// bpfCore integer types kernel enums.
func sanitizeCoreFieldNamesModule(m *ir.Module) {
	byID := metadataByID(m)
	coreEnumTypesModule(m, byID)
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

// coreEnumTypesModule turns each bpfCore integer type, such as "type bpfCoreScxExitKind int32", which TinyGo
// describes as a typedef of the integer, into an enum of the kernel's name, here enum scx_exit_kind, with no
// enumerators. CO-RE matches a field of enum type only against a local enum of the same name, as a C program's
// vmlinux.h declares it: a member of integer type does not resolve against the kernel's enum member.
func coreEnumTypesModule(m *ir.Module, byID map[int]*ir.MetadataNode) {
	for _, mn := range m.MetadataNodes {
		name := mn.Fields["name"]
		if mn.Kind != "DIDerivedType" || mn.Fields["tag"] != "DW_TAG_typedef" ||
			!strings.Contains(name, "bpfCore") || kernelTypeName(name) == "" {
			continue
		}
		base := byID[parseMetaID(mn.Fields["baseType"])]
		if base == nil || base.Kind != "DIBasicType" || base.Fields["size"] == "" {
			continue
		}
		switch base.Fields["encoding"] {
		case "DW_ATE_signed", "DW_ATE_unsigned":
		default:
			continue
		}
		baseType := mn.Fields["baseType"]
		for k := range maps.Clone(mn.Fields) {
			mn.DeleteField(k)
		}
		mn.Kind = "DICompositeType"
		mn.SetValue("tag", "DW_TAG_enumeration_type")
		mn.SetString("name", kernelTypeName(name))
		mn.SetValue("baseType", baseType)
		mn.SetValue("size", base.Fields["size"])
		mn.SetValue("elements", "!{}")
	}
}
