module github.com/kyleseneker/tinybpf/examples/tc

go 1.25.0

require (
	github.com/cilium/ebpf v0.22.0
	github.com/kyleseneker/tinybpf v0.8.1
	github.com/vishvananda/netlink v1.3.1
	golang.org/x/sys v0.43.0
)

require github.com/vishvananda/netns v0.0.5 // indirect

replace github.com/kyleseneker/tinybpf => ../..
