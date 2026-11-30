package transform

import (
	"context"
	"strings"
	"testing"
)

// callbackIR passes a function to bpf_loop with bpf.Callback, as TinyGo emits the generic call.
const callbackIR = `target triple = "x86_64-unknown-linux-gnu"

define i32 @probe(ptr %ctx) #0 {
entry:
  %cb = call ptr @"github.com/kyleseneker/tinybpf/bpf.Callback[func:{basic:uint64,basic:unsafe.Pointer}{basic:int64}]"(ptr undef, ptr @main.addIndex, ptr undef), !dbg !13
  %n = call i64 @"github.com/kyleseneker/tinybpf/bpf.Loop"(i32 10, ptr %cb, ptr null, i64 0, ptr undef)
  %r = trunc i64 %n to i32
  ret i32 %r
}

define internal i64 @main.addIndex(i64 %index, ptr %ctx, ptr %context) #0 {
entry:
  ret i64 0
}

define internal ptr @"github.com/kyleseneker/tinybpf/bpf.Callback[func:{basic:uint64,basic:unsafe.Pointer}{basic:int64}]"(ptr %fn.context, ptr %fn.funcptr, ptr %context) #0 {
entry:
  %0 = call ptr @"github.com/kyleseneker/tinybpf/bpf.callback"(ptr undef)
  ret ptr %0
}

declare ptr @"github.com/kyleseneker/tinybpf/bpf.callback"(ptr) #0

declare i64 @"github.com/kyleseneker/tinybpf/bpf.Loop"(i32, ptr, ptr, i64, ptr) #0

attributes #0 = { nounwind }

!13 = !{}
`

func TestCallbacks(t *testing.T) {
	lines, err := transformLines(context.Background(), strings.Split(callbackIR, "\n"), Options{Programs: []string{"probe"}})
	if err != nil {
		t.Fatal(err)
	}
	out := strings.Join(lines, "\n")
	for _, want := range []string{
		"%cb = getelementptr i8, ptr @main.addIndex, i64 0, !dbg !13",
		"define internal i64 @main.addIndex(",
		`section ".text"`,
	} {
		if !strings.Contains(out, want) {
			t.Errorf("output lacks %q:\n%s", want, out)
		}
	}
	for _, absent := range []string{"bpf.Callback", "bpf.callback"} {
		if strings.Contains(out, absent) {
			t.Errorf("output has %q:\n%s", absent, out)
		}
	}
}

func TestCallbacksRejectNonFunction(t *testing.T) {
	ir := strings.Replace(callbackIR, "(ptr undef, ptr @main.addIndex, ptr undef), !dbg !13",
		"(ptr %ctx, ptr %ctx, ptr undef), !dbg !13", 1)
	_, err := transformLines(context.Background(), strings.Split(ir, "\n"), Options{Programs: []string{"probe"}})
	if err == nil || !strings.Contains(err.Error(), "bpf.Callback takes a package-level function") {
		t.Errorf("error = %v, want a bpf.Callback error", err)
	}
}
