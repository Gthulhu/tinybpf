package elfcheck

import (
	"encoding/binary"
	"strings"
	"testing"
)

// btfTestType is one BTF type for tests: names for its members, enumerators, or parameters go in members, and the
// rest of its kind-specific data is zero.
type btfTestType struct {
	name    string
	kind    uint32
	members []string
}

// buildBTF encodes types as raw little-endian BTF.
func buildBTF(types ...btfTestType) []byte {
	le := binary.LittleEndian
	strs := []byte{0}
	addStr := func(s string) uint32 {
		if s == "" {
			return 0
		}
		off := len(strs)
		strs = append(append(strs, s...), 0)
		return uint32(off)
	}
	var typ []byte
	for _, t := range types {
		typ = le.AppendUint32(typ, addStr(t.name))
		typ = le.AppendUint32(typ, t.kind<<24|uint32(len(t.members)))
		typ = le.AppendUint32(typ, 0)
		n, _ := btfTrailerLen(t.kind, len(t.members))
		trailer := make([]byte, n)
		if len(t.members) > 0 && t.kind != btfKindDatasec {
			size := n / len(t.members)
			for i, m := range t.members {
				le.PutUint32(trailer[i*size:], addStr(m))
			}
		}
		typ = append(typ, trailer...)
	}
	hdr := make([]byte, btfHeaderLen)
	le.PutUint16(hdr, 0xeb9f)
	hdr[2] = 1
	le.PutUint32(hdr[4:], btfHeaderLen)
	le.PutUint32(hdr[12:], uint32(len(typ)))
	le.PutUint32(hdr[16:], uint32(len(typ)))
	le.PutUint32(hdr[20:], uint32(len(strs)))
	return append(append(hdr, typ...), strs...)
}

func TestCheckBTFNames(t *testing.T) {
	tests := []struct {
		name    string
		types   []btfTestType
		wantErr string
	}{
		{
			name: "valid object",
			types: []btfTestType{
				{kind: btfKindPtr},
				{name: "int", kind: btfKindInt},
				{name: "task_struct", kind: btfKindStruct, members: []string{"pid", "real_parent"}},
				{kind: btfKindStruct, members: []string{"type", "max_entries"}},
				{name: "handle_exec", kind: btfKindFunc},
				{kind: btfKindFuncProto, members: []string{"ctx", ""}},
				{name: "event_kind", kind: btfKindEnum, members: []string{"EXEC", "EXIT"}},
				{name: "minDurationNs", kind: btfKindVar},
				{name: ".rodata.str1.1", kind: btfKindDatasec, members: []string{""}},
			},
		},
		{
			name:    "dollar in a variable",
			types:   []btfTestType{{name: "main$string", kind: btfKindVar}},
			wantErr: `VAR has name "main$string"`,
		},
		{
			name:    "dot in a function, rejected before Linux 6.4",
			types:   []btfTestType{{name: "main.handle", kind: btfKindFunc}},
			wantErr: `FUNC has name "main.handle"`,
		},
		{
			name:    "method name",
			types:   []btfTestType{{name: "(*main.ptRegs).parm2", kind: btfKindFunc}},
			wantErr: "FUNC has name",
		},
		{
			name:    "named pointer",
			types:   []btfTestType{{name: "unsafe.Pointer", kind: btfKindPtr}},
			wantErr: `PTR has name "unsafe.Pointer"; the kernel requires none`,
		},
		{
			name:    "typedef without a name",
			types:   []btfTestType{{kind: btfKindTypedef}},
			wantErr: `TYPEDEF has name ""`,
		},
		{
			name:    "struct member with a slash",
			types:   []btfTestType{{name: "s", kind: btfKindStruct, members: []string{"internal/task.x"}}},
			wantErr: `STRUCT "s" member 0 has name "internal/task.x"`,
		},
		{
			name:    "enumerator without a name",
			types:   []btfTestType{{name: "e", kind: btfKindEnum, members: []string{""}}},
			wantErr: `ENUM "e" member 0 has name ""`,
		},
		{
			name:    "name too long for Linux 5.10",
			types:   []btfTestType{{name: strings.Repeat("a", 128), kind: btfKindVar}},
			wantErr: "VAR has name",
		},
		{
			name:    "section name with a space",
			types:   []btfTestType{{name: ".data bad", kind: btfKindDatasec}},
			wantErr: `DATASEC has name ".data bad"`,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			err := checkBTFNames(buildBTF(tt.types...))
			if tt.wantErr == "" {
				if err != nil {
					t.Fatalf("unexpected error: %v", err)
				}
				return
			}
			if err == nil || !strings.Contains(err.Error(), tt.wantErr) {
				t.Fatalf("error %v, want %q", err, tt.wantErr)
			}
		})
	}
}

func TestCheckBTFNamesMalformed(t *testing.T) {
	valid := buildBTF(btfTestType{name: "x", kind: btfKindVar})
	tests := []struct {
		name    string
		data    []byte
		wantErr string
	}{
		{"truncated header", valid[:10], "truncated header"},
		{"bad magic", append([]byte{0, 0}, valid[2:]...), "bad magic"},
		{"truncated type", buildBTF(btfTestType{name: "s", kind: btfKindStruct, members: []string{"a"}})[:btfHeaderLen+14], "out of bounds"},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if err := checkBTFNames(tt.data); err == nil || !strings.Contains(err.Error(), tt.wantErr) {
				t.Fatalf("error %v, want %q", err, tt.wantErr)
			}
		})
	}
}
