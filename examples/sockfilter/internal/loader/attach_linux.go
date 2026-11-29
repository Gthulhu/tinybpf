// SPDX-License-Identifier: BSD-3-Clause
// Copyright (c) 2022 Jacky Yin

//go:build linux

package loader

import (
	"encoding/binary"
	"fmt"
	"net"

	"golang.org/x/sys/unix"
)

// LoadAndAttach loads the collection from objectPath and attaches socket_handler to a raw packet socket bound to
// the named interface, as the C version does with SO_ATTACH_BPF.
func LoadAndAttach(objectPath, iface string) (*Loaded, error) {
	objs, err := Load(objectPath)
	if err != nil {
		return nil, err
	}
	l := &Loaded{Objects: objs}
	if l.sock, err = openRawSock(iface); err != nil {
		l.Close()
		return nil, err
	}
	if err := unix.SetsockoptInt(l.sock, unix.SOL_SOCKET, unix.SO_ATTACH_BPF, objs.SocketHandler.FD()); err != nil {
		l.Close()
		return nil, fmt.Errorf("attach to raw socket: %w", err)
	}
	return l, nil
}

// openRawSock opens a raw packet socket that receives every packet on the named interface.
func openRawSock(name string) (int, error) {
	ifi, err := net.InterfaceByName(name)
	if err != nil {
		return -1, fmt.Errorf("interface %s: %w", name, err)
	}
	all := htons(unix.ETH_P_ALL)
	sock, err := unix.Socket(unix.AF_PACKET, unix.SOCK_RAW|unix.SOCK_NONBLOCK|unix.SOCK_CLOEXEC, int(all))
	if err != nil {
		return -1, fmt.Errorf("create raw socket: %w", err)
	}
	if err := unix.Bind(sock, &unix.SockaddrLinklayer{Protocol: all, Ifindex: ifi.Index}); err != nil {
		_ = unix.Close(sock)
		return -1, fmt.Errorf("bind to %s: %w", name, err)
	}
	return sock, nil
}

// htons converts a 16-bit value to network byte order.
func htons(v uint16) uint16 {
	var b [2]byte
	binary.BigEndian.PutUint16(b[:], v)
	return binary.NativeEndian.Uint16(b[:])
}
