// SPDX-License-Identifier: MIT
// Copyright (c) 2017 Nathan Sweet
// Copyright (c) 2018, 2019 Cloudflare
// Copyright (c) 2019 Authors of Cilium

// Command sched_ext makes a sched_ext scheduler with the kernel's default operations the system's scheduler until
// interrupted, like sched_ext from cilium/ebpf's examples.
package main

import (
	"flag"
	"log"
	"os"
	"os/signal"
	"syscall"

	"github.com/kyleseneker/tinybpf/examples/sched_ext/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/sched_ext.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	loaded, err := loader.LoadAndAttach(objectPath)
	if err != nil {
		log.Fatal(err)
	}
	defer loaded.Close()

	stopper := make(chan os.Signal, 1)
	signal.Notify(stopper, os.Interrupt, syscall.SIGTERM)

	<-stopper

	log.Print("quit sched_ext")
}
