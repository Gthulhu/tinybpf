package main

import (
	"strings"
	"testing"
)

func TestCgroup2Mount(t *testing.T) {
	tests := []struct {
		name    string
		mounts  string
		want    string
		wantErr bool
	}{
		{
			name: "unified hierarchy",
			mounts: "proc /proc proc rw,nosuid,nodev,noexec,relatime 0 0\n" +
				"cgroup2 /sys/fs/cgroup cgroup2 rw,nosuid,nodev,noexec,relatime,nsdelegate 0 0\n",
			want: "/sys/fs/cgroup",
		},
		{
			name: "hybrid hierarchy",
			mounts: "tmpfs /sys/fs/cgroup tmpfs ro,nosuid,nodev,noexec,mode=755 0 0\n" +
				"cgroup2 /sys/fs/cgroup/unified cgroup2 rw,nosuid,nodev,noexec,relatime 0 0\n" +
				"cgroup /sys/fs/cgroup/memory cgroup rw,nosuid,nodev,noexec,relatime,memory 0 0\n",
			want: "/sys/fs/cgroup/unified",
		},
		{
			name: "first of several",
			mounts: "cgroup2 /sys/fs/cgroup cgroup2 rw 0 0\n" +
				"cgroup2 /mnt/cgroup cgroup2 rw 0 0\n",
			want: "/sys/fs/cgroup",
		},
		{
			name:    "cgroup v1 only",
			mounts:  "cgroup /sys/fs/cgroup/memory cgroup rw,memory 0 0\n",
			wantErr: true,
		},
		{
			name:    "empty",
			wantErr: true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got, err := cgroup2Mount(strings.NewReader(tt.mounts))
			if (err != nil) != tt.wantErr {
				t.Fatalf("err = %v, wantErr %v", err, tt.wantErr)
			}
			if got != tt.want {
				t.Errorf("cgroup2Mount() = %q, want %q", got, tt.want)
			}
		})
	}
}
