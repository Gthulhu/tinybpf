// Command execsnoop traces new processes via execve, like BCC's libbpf-tools execsnoop.
package main

import (
	"context"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"syscall"

	"github.com/kyleseneker/tinybpf/examples/execsnoop/internal/loader"
	"github.com/kyleseneker/tinybpf/examples/execsnoop/internal/reader"
)

func main() {
	var objectPath string
	var uid int64
	flag.StringVar(&objectPath, "object", "build/execsnoop.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Int64Var(&uid, "uid", -1, "Only show processes run by this uid.")
	flag.Parse()

	loaded, err := loader.LoadAndAttach(objectPath)
	if err != nil {
		fmt.Fprintf(os.Stderr, "failed to load/attach: %v\n", err)
		os.Exit(1)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	if err := reader.Run(ctx, loaded.EventsMap, os.Stdout, uid); err != nil {
		fmt.Fprintf(os.Stderr, "reader error: %v\n", err)
		os.Exit(1)
	}
}
