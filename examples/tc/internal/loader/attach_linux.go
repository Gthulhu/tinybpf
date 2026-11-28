// SPDX-License-Identifier: BSD-2-Clause
// Copyright (c) 2022 Hengqi Chen

//go:build linux

package loader

import (
	"errors"
	"fmt"

	"github.com/vishvananda/netlink"
	"golang.org/x/sys/unix"
)

// tcHook is the clsact qdisc and filter a program is attached with.
type tcHook struct {
	qdisc       *netlink.GenericQdisc
	filter      *netlink.BpfFilter
	hookCreated bool
}

// LoadAndAttach loads the collection from objectPath and attaches tc_ingress to the ingress hook of the interface
// with index ifindex, as libbpf's bpf_tc_hook_create and bpf_tc_attach do: a clsact qdisc, created unless the
// interface already has one, and a direct-action BPF filter with handle 1 and priority 1.
func LoadAndAttach(objectPath string, ifindex int) (*Loaded, error) {
	objs, err := Load(objectPath)
	if err != nil {
		return nil, err
	}
	l := &Loaded{Objects: objs}
	l.qdisc = &netlink.GenericQdisc{
		QdiscAttrs: netlink.QdiscAttrs{
			LinkIndex: ifindex,
			Handle:    netlink.MakeHandle(0xffff, 0),
			Parent:    netlink.HANDLE_CLSACT,
		},
		QdiscType: "clsact",
	}
	switch err := netlink.QdiscAdd(l.qdisc); {
	case err == nil:
		l.hookCreated = true
	case errors.Is(err, unix.EEXIST):
		// Another program or user created it; leave it in place on Close, as the C version does.
	default:
		l.Close()
		return nil, fmt.Errorf("create clsact qdisc: %w", err)
	}
	filter := &netlink.BpfFilter{
		FilterAttrs: netlink.FilterAttrs{
			LinkIndex: ifindex,
			Parent:    netlink.HANDLE_MIN_INGRESS,
			Handle:    1,
			Protocol:  unix.ETH_P_ALL,
			Priority:  1,
		},
		Fd:           objs.TcIngress.FD(),
		Name:         "tc_ingress",
		DirectAction: true,
	}
	if err := netlink.FilterAdd(filter); err != nil {
		l.Close()
		return nil, fmt.Errorf("attach TC filter: %w", err)
	}
	l.filter = filter
	return l, nil
}

// detach removes the filter, and the qdisc if LoadAndAttach created it.
func (h *tcHook) detach() {
	if h.filter != nil {
		_ = netlink.FilterDel(h.filter)
	}
	if h.hookCreated {
		_ = netlink.QdiscDel(h.qdisc)
	}
}
