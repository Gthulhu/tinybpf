package transform

import (
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestSystemScopeAtomicsModule(t *testing.T) {
	tests := []struct {
		name string
		body string
		want string
	}{
		{
			name: "atomicrmw",
			body: "  %1 = atomicrmw add ptr %0, i32 1 syncscope(\"singlethread\") seq_cst, align 4",
			want: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4",
		},
		{
			name: "cmpxchg",
			body: "  %1 = cmpxchg ptr %0, i32 0, i32 1 syncscope(\"singlethread\") seq_cst seq_cst, align 4",
			want: "  %1 = cmpxchg ptr %0, i32 0, i32 1 seq_cst seq_cst, align 4",
		},
		{
			name: "atomic load",
			body: "  %1 = load atomic i32, ptr %0 syncscope(\"singlethread\") seq_cst, align 4",
			want: "  %1 = load atomic i32, ptr %0 seq_cst, align 4",
		},
		{
			name: "atomic store",
			body: "  store atomic i32 1, ptr %0 syncscope(\"singlethread\") seq_cst, align 4",
			want: "  store atomic i32 1, ptr %0 seq_cst, align 4",
		},
		{
			name: "fence",
			body: "  fence syncscope(\"singlethread\") seq_cst",
			want: "  fence seq_cst",
		},
		{
			name: "system scope is left alone",
			body: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4",
			want: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m, err := ir.Parse("define void @f(ptr %0) {\nentry:\n" + tt.body + "\n  ret void\n}\n")
			if err != nil {
				t.Fatal(err)
			}
			systemScopeAtomicsModule(m)
			if out := ir.Serialize(m); !strings.Contains(out, tt.want+"\n") {
				t.Errorf("output does not contain %q:\n%s", tt.want, out)
			}
		})
	}
}

func TestRelaxUnusedAtomicAddsModule(t *testing.T) {
	tests := []struct {
		name string
		body string
		want string
	}{
		{
			name: "unused result",
			body: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4\n  ret i32 2",
			want: "  %1 = atomicrmw add ptr %0, i32 1 monotonic, align 4",
		},
		{
			name: "unused result with metadata",
			body: "  %1 = atomicrmw add ptr %0, i64 1 seq_cst, align 8, !dbg !7\n  ret i32 2",
			want: "  %1 = atomicrmw add ptr %0, i64 1 monotonic, align 8, !dbg !7",
		},
		{
			name: "unused volatile result with sync scope",
			body: "  %1 = atomicrmw volatile add ptr %0, i32 1 syncscope(\"singlethread\") seq_cst, align 4\n  ret i32 2",
			want: "  %1 = atomicrmw volatile add ptr %0, i32 1 syncscope(\"singlethread\") monotonic, align 4",
		},
		{
			name: "used result",
			body: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4\n  ret i32 %1",
			want: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4",
		},
		{
			name: "result used in a later block",
			body: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4\n  br label %2\n\n2:\n  %3 = phi i32 [ %1, %entry ]\n  ret i32 %3",
			want: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4",
		},
		{
			name: "name is a prefix of a used name",
			body: "  %1 = atomicrmw add ptr %0, i32 1 seq_cst, align 4\n  %10 = load i32, ptr %0, align 4\n  ret i32 %10",
			want: "  %1 = atomicrmw add ptr %0, i32 1 monotonic, align 4",
		},
		{
			name: "other operations keep their ordering",
			body: "  %1 = atomicrmw or ptr %0, i32 1 seq_cst, align 4\n  ret i32 2",
			want: "  %1 = atomicrmw or ptr %0, i32 1 seq_cst, align 4",
		},
		{
			name: "weaker ordering is left alone",
			body: "  %1 = atomicrmw add ptr %0, i32 1 acquire, align 4\n  ret i32 2",
			want: "  %1 = atomicrmw add ptr %0, i32 1 acquire, align 4",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			m, err := ir.Parse("define i32 @f(ptr %0) {\nentry:\n" + tt.body + "\n}\n")
			if err != nil {
				t.Fatal(err)
			}
			relaxUnusedAtomicAddsModule(m)
			if out := ir.Serialize(m); !strings.Contains(out, tt.want+"\n") {
				t.Errorf("output does not contain %q:\n%s", tt.want, out)
			}
		})
	}
}
