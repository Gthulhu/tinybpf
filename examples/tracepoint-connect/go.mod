module github.com/kyleseneker/tinybpf/examples/tracepoint-connect

go 1.25.0

require (
	github.com/cilium/ebpf v0.22.0
	github.com/kyleseneker/tinybpf v0.8.1
)

require golang.org/x/sys v0.43.0 // indirect

replace github.com/kyleseneker/tinybpf => ../..
