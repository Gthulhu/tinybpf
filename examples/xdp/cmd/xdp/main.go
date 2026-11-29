// SPDX-License-Identifier: MIT
// Copyright (c) 2017 Nathan Sweet
// Copyright (c) 2018, 2019 Cloudflare
// Copyright (c) 2019 Authors of Cilium

// Command xdp attaches an XDP program to a network interface that counts the packets from each IPv4 source address
// in an LRU hash map, and prints the map's contents every second, like xdp from cilium/ebpf's examples.
package main

import (
	"context"
	"flag"
	"fmt"
	"log"
	"net"
	"net/netip"
	"os"
	"os/signal"
	"strings"
	"syscall"
	"time"

	"github.com/cilium/ebpf"

	"github.com/kyleseneker/tinybpf/examples/xdp/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/xdp.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()
	if flag.NArg() < 1 {
		log.Fatalf("Please specify a network interface")
	}

	if err := run(objectPath, flag.Arg(0)); err != nil {
		log.Fatal(err)
	}
}

// run attaches the program to the named interface and prints the map's contents every second until interrupted.
func run(objectPath, ifaceName string) error {
	// Look up the network interface by name.
	iface, err := net.InterfaceByName(ifaceName)
	if err != nil {
		return fmt.Errorf("lookup network iface %q: %w", ifaceName, err)
	}

	// Load the program into the kernel and attach it.
	loaded, err := loader.LoadAndAttach(objectPath, iface.Index)
	if err != nil {
		return err
	}
	defer loaded.Close()

	log.Printf("Attached XDP program to iface %q (index %d)", iface.Name, iface.Index)
	log.Printf("Press Ctrl-C to exit and remove the program")

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	// Print the contents of the BPF hash map (source IP address -> packet count).
	ticker := time.NewTicker(1 * time.Second)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return nil
		case <-ticker.C:
		}
		s, err := formatMapContents(loaded.Objects.XdpStatsMap)
		if err != nil {
			log.Printf("Error reading map: %s", err)
			continue
		}
		log.Printf("Map contents:\n%s", s)
	}
}

// formatMapContents returns a line for each entry of the map, its source address and packet count.
func formatMapContents(m *ebpf.Map) (string, error) {
	var (
		sb  strings.Builder
		key netip.Addr
		val uint32
	)
	iter := m.Iterate()
	for iter.Next(&key, &val) {
		sourceIP := key // IPv4 source address in network byte order.
		packetCount := val
		fmt.Fprintf(&sb, "\t%s => %d\n", sourceIP, packetCount)
	}
	return sb.String(), iter.Err()
}
