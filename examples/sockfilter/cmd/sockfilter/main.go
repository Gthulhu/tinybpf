// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2022 Jacky Yin

// Command sockfilter prints the protocol, addresses, and ports of each IPv4 packet arriving on an interface, from a
// socket filter on a raw packet socket, like sockfilter from libbpf-bootstrap.
package main

import (
	"context"
	"errors"
	"flag"
	"fmt"
	"io"
	"net"
	"os"
	"os/signal"
	"syscall"

	"github.com/cilium/ebpf/ringbuf"

	"github.com/kyleseneker/tinybpf/examples/sockfilter/internal/event"
	"github.com/kyleseneker/tinybpf/examples/sockfilter/internal/loader"
)

func main() {
	var objectPath, iface string
	flag.StringVar(&objectPath, "object", "build/sockfilter.bpf.o", "Path to BPF object built by tinybpf.")
	flag.StringVar(&iface, "i", "lo", "Network interface to attach.")
	flag.Parse()

	if err := run(objectPath, iface); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

// run attaches the program and prints each packet until interrupted.
func run(objectPath, iface string) error {
	loaded, err := loader.LoadAndAttach(objectPath, iface)
	if err != nil {
		return fmt.Errorf("failed to load/attach: %w", err)
	}
	defer loaded.Close()

	rd, err := ringbuf.NewReader(loaded.Objects.Rb)
	if err != nil {
		return fmt.Errorf("create ring buffer reader: %w", err)
	}
	defer func() { _ = rd.Close() }()

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	go func() {
		<-ctx.Done()
		_ = rd.Close()
	}()

	for {
		record, err := rd.Read()
		if errors.Is(err, ringbuf.ErrClosed) {
			return nil
		}
		if err != nil {
			return fmt.Errorf("read ring buffer: %w", err)
		}
		p, err := event.Decode(record.RawSample)
		if err != nil {
			fmt.Fprintf(os.Stderr, "decode: %v\n", err)
			continue
		}
		printPacket(os.Stdout, p)
	}
}

// printPacket prints a packet addressed to this host in the C version's format.
func printPacket(w io.Writer, p event.Packet) {
	if p.PktType != event.PacketHost {
		return
	}
	ifi, err := net.InterfaceByIndex(int(p.Ifindex))
	if err != nil {
		return
	}
	fmt.Fprintf(w, "interface: %s\tprotocol: %s\t%s:%d(src) -> %s:%d(dst)\n",
		ifi.Name, event.ProtoName(p.IPProto), p.Src.Addr(), p.Src.Port(), p.Dst.Addr(), p.Dst.Port())
}
