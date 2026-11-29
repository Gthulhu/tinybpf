// SPDX-License-Identifier: MIT
// Copyright (c) 2017 Nathan Sweet
// Copyright (c) 2018, 2019 Cloudflare
// Copyright (c) 2019 Authors of Cilium

// Command cgroup_skb attaches a program to the egress hook of the first-mounted cgroup v2 hierarchy's root that counts
// the packets its processes send, and prints the count every second, like cgroup_skb from cilium/ebpf's examples.
package main

import (
	"context"
	"flag"
	"fmt"
	"log"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/kyleseneker/tinybpf/examples/cgroup_skb/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/cgroup_skb.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	if err := run(objectPath); err != nil {
		log.Fatal(err)
	}
}

// run attaches the program to the cgroup v2 root and prints the packet count every second until interrupted.
func run(objectPath string) error {
	// Get the first-mounted cgroupv2 path.
	cgroupPath, err := detectCgroupPath()
	if err != nil {
		return err
	}

	// Link the count_egress_packets program to the cgroup.
	loaded, err := loader.LoadAndAttach(objectPath, cgroupPath)
	if err != nil {
		return err
	}
	defer loaded.Close()

	log.Println("Counting packets...")

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	// Read loop reporting the total number of packets sent, once per second.
	ticker := time.NewTicker(1 * time.Second)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return nil
		case <-ticker.C:
		}
		var value uint64
		if err := loaded.Objects.PktCount.Lookup(uint32(0), &value); err != nil {
			return fmt.Errorf("reading map: %w", err)
		}
		log.Printf("number of packets: %d\n", value)
	}
}
