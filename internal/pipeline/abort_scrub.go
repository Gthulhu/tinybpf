package pipeline

import (
	"io"
	"os"
	"path/filepath"

	"github.com/kyleseneker/tinybpf/diag"
	"github.com/kyleseneker/tinybpf/internal/ir"
	"github.com/kyleseneker/tinybpf/internal/transform"
)

// scrubAbortFromOptimized re-parses the post-opt IR, strips @abort and
// @llvm.trap calls, and replaces unreachable terminators with default returns,
// then re-serializes the result. opt re-introduces these constructs on TinyGo
// panic paths; the BPF llc backend rejects both.
func scrubAbortFromOptimized(path string, w io.Writer) error {
	data, err := os.ReadFile(filepath.Clean(path))
	if err != nil {
		return diag.Wrap(diag.StageOpt, err, "read optimized IR for abort scrub")
	}
	m, err := ir.Parse(string(data))
	if err != nil {
		return diag.Wrap(diag.StageOpt, err, "parse optimized IR for abort scrub")
	}
	if err := transform.PostOptScrub(m, w); err != nil {
		return diag.Wrap(diag.StageOpt, err, "post-opt scrub")
	}
	out := ir.Serialize(m)
	if out == string(data) {
		return nil
	}
	if err := os.WriteFile(filepath.Clean(path), []byte(out), 0o600); err != nil { //nolint:gosec // path is the just-read post-opt IR artifact
		return diag.Wrap(diag.StageOpt, err, "write scrubbed IR")
	}
	return nil
}
