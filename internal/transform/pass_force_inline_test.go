package transform

import (
	"strings"
	"testing"

	"github.com/kyleseneker/tinybpf/internal/ir"
)

func TestForceInlineModule(t *testing.T) {
	tests := []struct {
		name       string
		define     string
		attrs      string
		wantInline bool
		wantErr    string
	}{
		{
			name:       "returns a named struct",
			define:     "define internal %main.event @main.newEvent(ptr %m, i64 %n, ptr %context) #0 {",
			wantInline: true,
		},
		{
			name:       "returns several values",
			define:     "define internal { i32, i1 } @main.parse(ptr %ctx, ptr %context) #0 {",
			wantInline: true,
		},
		{
			name:       "takes an aggregate by value",
			define:     "define internal i64 @main.sum([2 x i64] %a, ptr %context) #0 {",
			wantInline: true,
		},
		{
			name:       "six parameters with the context",
			define:     "define internal i64 @main.f(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e, ptr %context) #0 {",
			wantInline: true,
		},
		{
			name:   "five parameters with the context",
			define: "define internal i64 @main.f(i64 %a, i64 %b, i64 %c, i64 %d, ptr %context) #0 {",
		},
		{
			name:   "returns a scalar",
			define: "define internal i64 @main.pathAddr(ptr dereferenceable_or_null(52) %d, ptr %context) #0 {",
		},
		{
			name:    "marked noinline",
			define:  "define internal %main.event @main.newEvent(ptr %m, ptr %context) #0 {",
			attrs:   "noinline nounwind",
			wantErr: "function main.newEvent returns an aggregate",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			attrs := tt.attrs
			if attrs == "" {
				attrs = "nounwind"
			}
			src := tt.define + "\nentry:\n  unreachable\n}\n\nattributes #0 = { " + attrs + " }\n"
			m, err := ir.Parse(src)
			if err != nil {
				t.Fatal(err)
			}
			err = forceInlineModule(m)
			if tt.wantErr != "" {
				if err == nil || !strings.Contains(err.Error(), tt.wantErr) {
					t.Fatalf("err = %v, want it to contain %q", err, tt.wantErr)
				}
				return
			}
			if err != nil {
				t.Fatal(err)
			}
			if got := strings.Contains(ir.Serialize(m), " alwaysinline "); got != tt.wantInline {
				t.Errorf("alwaysinline = %v, want %v:\n%s", got, tt.wantInline, ir.Serialize(m))
			}
		})
	}
}
