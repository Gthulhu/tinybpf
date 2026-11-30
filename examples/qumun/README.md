# qumun

A Go port of the BPF half of [qumun](https://github.com/Gthulhu/qumun), a sched_ext scheduler whose policy runs in a
Go program in userspace (`ebpf/main.bpf.c`, based on scx_rustland_core). The BPF half sends each task that becomes
ready to run to userspace through a ring buffer, and dispatches the tasks userspace sends back through a user ring
buffer, each to a CPU or a shared queue with a deadline. In kernel mode, which the loader turns on, it schedules every
task by deadline in BPF, as scx_bpfland does.

```mermaid
graph LR
    subgraph Kernel
        A["enqueue"] -->|queued ring buffer| B
        C["dispatch"] --> D["per-CPU and shared DSQs"]
    end
    subgraph Userspace
        B["qumun's Go scheduler"] -->|dispatched user ring buffer| C
    end
```

The object is a drop-in for the C one: its maps, programs, struct_ops map, and variables have the C object's names,
types, and sizes, so qumun's loader, its libbpf skeleton (`bpftool gen skeleton`), and its C wrappers build and open it
unchanged.

**Concepts:** a struct_ops scheduler with thirteen operations, one sleepable (`//go:section struct_ops.s`); syscall
programs; typed maps (`bpf.MapOf`) with task storage, `struct bpf_cpumask __kptr` members, and a `struct bpf_timer`;
ring buffers both ways, with a `bpf.Callback` for `bpf_user_ringbuf_drain` and the timer; kfuncs, with
`bpf.KsymExists` and flavors (`___v2`, `___compat`) for the ones that differ between kernels, as scx's
`compat.bpf.h` does; `.rodata` variables (`const volatile` in C) the loader sets, `.data`, `.bss`, and
`.data.uei_dump`; Kconfig options and per-CPU kernel variables (`//go:extern`); CO-RE reads and writes of
`task_struct` and `sched_ext_entity`, and field and type existence checks; open-coded iterators
(`bpf_iter_num_*`, C's `bpf_for`); atomics.

## Prerequisites

- To build: kernel BTF with sched_ext, the host's (`CONFIG_SCHED_CLASS_EXT=y`, Linux 6.12+) or a copy of one in
  `KERNEL_BTF`
- To run: qumun's userspace scheduler, Linux 6.12+ with sched_ext, and root
- [Toolchain requirements](../../docs/getting-started.md#prerequisites)

## Build

```bash
./scripts/build.sh                                   # on a sched_ext kernel
KERNEL_BTF=/path/to/vmlinux.btf ./scripts/build.sh   # anywhere else
./scripts/verify.sh                                  # libbpf opens it through a skeleton
```

## Run with qumun

Build qumun as usual, with the object this example builds in place of the C one. Its Makefile builds the object
from `ebpf/main.bpf.c` only when that is newer, and generates the skeleton from the object:

```bash
cp build/main.bpf.o /path/to/qumun/ebpf/main.bpf.o
cd /path/to/qumun
make build
sudo ./main
```

## Differences from the C version

- `SCX_ENQ_CPU_SELECTED` is the kernel's value (`1 << 10`) instead of a CO-RE enum relocation, which tinybpf does not
  emit yet; the kernels qumun supports (6.12+) all have it.
- Debug messages are those of the C version without scx's `file:line` prefix on `scx_bpf_error`.
- A division by zero, which TinyGo checks, returns from the function instead of giving 0, as BPF's division does; the
  divisors are a task's weight and the loader's time slice, which are never zero.
- cilium/ebpf v0.22 does not load the object: it supports neither weak Kconfig options nor typed kernel variables
  (`sd_llc_id`, `sched_core_priority`), which libbpf, qumun's loader, does.
