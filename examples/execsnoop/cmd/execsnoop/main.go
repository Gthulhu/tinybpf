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
	cfg := loader.Config{}
	var maxArgs uint
	flag.StringVar(&objectPath, "object", "build/execsnoop.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Int64Var(&cfg.UID, "uid", -1, "Only show processes run by this uid.")
	flag.BoolVar(&cfg.IncludeFailed, "failed", false, "Also show failed exec calls.")
	flag.UintVar(&maxArgs, "max-args", 20, "Maximum number of arguments to capture (1-60).")
	flag.Parse()
	if maxArgs < 1 || maxArgs > 60 {
		fmt.Fprintln(os.Stderr, "--max-args must be between 1 and 60")
		os.Exit(2)
	}
	cfg.MaxArgs = uint32(maxArgs)

	loaded, err := loader.LoadAndAttach(objectPath, cfg)
	if err != nil {
		fmt.Fprintf(os.Stderr, "failed to load/attach: %v\n", err)
		os.Exit(1)
	}
	defer loaded.Close()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	if err := reader.Run(ctx, loaded.EventsMap, os.Stdout, int32(cfg.MaxArgs)); err != nil {
		fmt.Fprintf(os.Stderr, "reader error: %v\n", err)
		os.Exit(1)
	}
}
