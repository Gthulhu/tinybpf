// SPDX-License-Identifier: MIT
// Copyright (c) 2017 Nathan Sweet
// Copyright (c) 2018, 2019 Cloudflare
// Copyright (c) 2019 Authors of Cilium

package main

import (
	"bufio"
	"errors"
	"io"
	"os"
	"strings"
)

// detectCgroupPath returns the mount point of the first cgroup2 file system in /proc/mounts.
func detectCgroupPath() (string, error) {
	f, err := os.Open("/proc/mounts")
	if err != nil {
		return "", err
	}
	defer func() { _ = f.Close() }()
	return cgroup2Mount(f)
}

// cgroup2Mount returns the mount point of the first cgroup2 file system in a mount table in /proc/mounts format.
func cgroup2Mount(mounts io.Reader) (string, error) {
	scanner := bufio.NewScanner(mounts)
	for scanner.Scan() {
		// example fields: cgroup2 /sys/fs/cgroup/unified cgroup2 rw,nosuid,nodev,noexec,relatime 0 0
		fields := strings.Split(scanner.Text(), " ")
		if len(fields) >= 3 && fields[2] == "cgroup2" {
			return fields[1], nil
		}
	}
	if err := scanner.Err(); err != nil {
		return "", err
	}
	return "", errors.New("cgroup2 not mounted")
}
