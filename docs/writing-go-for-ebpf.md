# Writing Go for eBPF

The BPF verifier statically analyzes every execution path before load and
rejects programs that violate memory safety, exceed the 512-byte stack, use
unbounded loops, or call disallowed helpers. The constraints below reflect
those rules plus the subset of Go that TinyGo can compile with
`-gc=none -scheduler=none -panic=trap -opt=0`.

## Language constraints

Only a subset of Go is compatible with the BPF sandbox.

### Supported

- Integer types (`uint8`--`uint64`, `int8`--`int64`)
- Structs with fixed-size layouts
- Pointers and `unsafe.Pointer`
- Control flow: `if`/`else`, `for` with bounded iterations
- `unsafe.Sizeof`, `unsafe.Offsetof`
- Constants and `const` blocks

### Unsupported

| Feature | Why |
|---------|-----|
| Heap allocation (`new`, `make`, `append`) | No heap in BPF; `tinybpf` rewrites `runtime.alloc` to stack via the [`replace-alloc` pass](architecture.md#ir-transformation-pipeline), but explicit heap use fails |
| Strings | Use `[N]byte` arrays |
| Interfaces | Require runtime type dispatch |
| Goroutines and channels | No concurrency in BPF |
| Maps and dynamic slices | Require heap |
| Standard library (`fmt`, `os`, etc.) | Depends on runtime and syscalls |
| Floating point | Not supported by BPF instruction set |
| Unbounded loops | Rejected by verifier |

## Program structure

A BPF program needs three things: a map definition, helper declarations, and an exported entry point.

```go
//go:build tinygo

package main

import "unsafe"

type bpfMapDef struct {
    Type       uint32
    KeySize    uint32
    ValueSize  uint32
    MaxEntries uint32
    MapFlags   uint32
}

var events = bpfMapDef{Type: 27, MaxEntries: 1 << 24} // BPF_MAP_TYPE_RINGBUF

// bpf_get_current_pid_tgid, declared without a body; tinybpf rewrites calls to the helper.
func bpfGetCurrentPidTgid() uint64

//export my_program
func my_program(ctx unsafe.Pointer) int32 {
    return 0
}

func main() {}
```

### Conventions

| Convention | Details |
|------------|---------|
| Build tag | `//go:build tinygo` -- add a `_stub.go` with `//go:build !tinygo` for IDE compatibility |
| Entry points | `//export funcname` (not `//go:export`) |
| Helpers | A function without a body, named `bpf` plus the helper's name in camel case: `bpfGetCurrentPidTgid` for `bpf_get_current_pid_tgid`. Case and underscores are ignored, so `bpfGetCurrentUIDGID` and `bpf_get_current_uid_gid` also work |
| Compilation | `tinygo build -gc=none -scheduler=none -panic=trap -opt=0` |

### TinyGo features used

| Feature | Purpose |
|---------|---------|
| `//export` | Prevents dead code elimination of entry points |
| Functions without a body | External declarations that tinybpf rewrites by name to BPF helper calls, CO-RE intrinsics, and kfunc calls |
| `-gc=none -scheduler=none -panic=trap -opt=0` | Eliminates runtime and replaces panics with trap; `-opt=0` leaves optimization to tinybpf's `opt` stage so `bpfCore` field accesses stay typed for CO-RE |

## Map types

`Type` field values for `bpfMapDef` (from `include/uapi/linux/bpf.h`):

| Constant | Value | Use |
|----------|-------|-----|
| `BPF_MAP_TYPE_HASH` | 1 | Key-value store |
| `BPF_MAP_TYPE_ARRAY` | 2 | Fixed-size integer-indexed array |
| `BPF_MAP_TYPE_PROG_ARRAY` | 3 | Tail call program array |
| `BPF_MAP_TYPE_PERF_EVENT_ARRAY` | 4 | Per-CPU perf event output |
| `BPF_MAP_TYPE_PERCPU_HASH` | 5 | Per-CPU hash map |
| `BPF_MAP_TYPE_PERCPU_ARRAY` | 6 | Per-CPU array |
| `BPF_MAP_TYPE_LRU_HASH` | 9 | LRU hash map |
| `BPF_MAP_TYPE_LRU_PERCPU_HASH` | 10 | Per-CPU LRU hash |
| `BPF_MAP_TYPE_LPM_TRIE` | 11 | Longest prefix match (IP routing) |
| `BPF_MAP_TYPE_ARRAY_OF_MAPS` | 12 | Array of inner maps |
| `BPF_MAP_TYPE_HASH_OF_MAPS` | 13 | Hash of inner maps |
| `BPF_MAP_TYPE_RINGBUF` | 27 | Lock-free ring buffer |

## Supported BPF helpers

IDs from `___BPF_FUNC_MAPPER` in `include/uapi/linux/bpf.h`, auto-generated via `go generate` (pinned to kernel v6.18). The helper list is frozen at 211 entries; new kernel extensions use kfuncs instead. Unrecognized helpers produce an error during transformation with fuzzy-match suggestions.

The categories below show the most commonly used helpers grouped by function.
For the complete 211-entry table, see `internal/transform/bpfhelpers_gen.go`
(generated; do not hand-edit).

### Map operations

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfMapLookupElem` | `bpf_map_lookup_elem` | 1 |
| `bpfMapUpdateElem` | `bpf_map_update_elem` | 2 |
| `bpfMapDeleteElem` | `bpf_map_delete_elem` | 3 |
| `bpfMapPushElem` | `bpf_map_push_elem` | 87 |
| `bpfMapPopElem` | `bpf_map_pop_elem` | 88 |
| `bpfMapPeekElem` | `bpf_map_peek_elem` | 89 |
| `bpfMapLookupPercpuElem` | `bpf_map_lookup_percpu_elem` | 195 |
| `bpfForEachMapElem` | `bpf_for_each_map_elem` | 164 |

### Time

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfKtimeGetNs` | `bpf_ktime_get_ns` | 5 |
| `bpfKtimeGetBootNs` | `bpf_ktime_get_boot_ns` | 125 |
| `bpfKtimeGetCoarseNs` | `bpf_ktime_get_coarse_ns` | 160 |
| `bpfKtimeGetTaiNs` | `bpf_ktime_get_tai_ns` | 208 |
| `bpfJiffies64` | `bpf_jiffies64` | 118 |

### Print / trace

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfTracePrintk` | `bpf_trace_printk` | 6 |
| `bpfTraceVprintk` | `bpf_trace_vprintk` | 177 |
| `bpfSnprintf` | `bpf_snprintf` | 165 |

### Process / task info

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfGetCurrentPidTgid` | `bpf_get_current_pid_tgid` | 14 |
| `bpfGetCurrentUidGid` | `bpf_get_current_uid_gid` | 15 |
| `bpfGetCurrentComm` | `bpf_get_current_comm` | 16 |
| `bpfGetCurrentTask` | `bpf_get_current_task` | 35 |
| `bpfGetCurrentTaskBtf` | `bpf_get_current_task_btf` | 158 |
| `bpfGetCurrentCgroupId` | `bpf_get_current_cgroup_id` | 80 |
| `bpfGetCurrentAncestorCgroupId` | `bpf_get_current_ancestor_cgroup_id` | 123 |
| `bpfGetNsCurrentPidTgid` | `bpf_get_ns_current_pid_tgid` | 120 |
| `bpfCurrentTaskUnderCgroup` | `bpf_current_task_under_cgroup` | 37 |
| `bpfTaskPtRegs` | `bpf_task_pt_regs` | 175 |
| `bpfCopyFromUser` | `bpf_copy_from_user` | 148 |

### Ring buffer

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfRingbufOutput` | `bpf_ringbuf_output` | 130 |
| `bpfRingbufReserve` | `bpf_ringbuf_reserve` | 131 |
| `bpfRingbufSubmit` | `bpf_ringbuf_submit` | 132 |
| `bpfRingbufDiscard` | `bpf_ringbuf_discard` | 133 |
| `bpfRingbufQuery` | `bpf_ringbuf_query` | 134 |

### Perf event

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfPerfEventOutput` | `bpf_perf_event_output` | 25 |
| `bpfPerfEventReadValue` | `bpf_perf_event_read_value` | 55 |

### Probe / memory access

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfProbeRead` | `bpf_probe_read` | 4 |
| `bpfProbeReadStr` | `bpf_probe_read_str` | 45 |
| `bpfProbeWriteUser` | `bpf_probe_write_user` | 36 |
| `bpfProbeReadUser` | `bpf_probe_read_user` | 112 |
| `bpfProbeReadUserStr` | `bpf_probe_read_user_str` | 114 |
| `bpfProbeReadKernel` | `bpf_probe_read_kernel` | 113 |
| `bpfProbeReadKernelStr` | `bpf_probe_read_kernel_str` | 115 |

### Networking / skb

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfSkbStoreBytes` | `bpf_skb_store_bytes` | 9 |
| `bpfSkbLoadBytes` | `bpf_skb_load_bytes` | 26 |
| `bpfSkbLoadBytesRelative` | `bpf_skb_load_bytes_relative` | 68 |
| `bpfL3CsumReplace` | `bpf_l3_csum_replace` | 10 |
| `bpfL4CsumReplace` | `bpf_l4_csum_replace` | 11 |
| `bpfCsumDiff` | `bpf_csum_diff` | 28 |
| `bpfCsumUpdate` | `bpf_csum_update` | 40 |
| `bpfCsumLevel` | `bpf_csum_level` | 135 |
| `bpfCloneRedirect` | `bpf_clone_redirect` | 13 |
| `bpfRedirect` | `bpf_redirect` | 23 |
| `bpfRedirectMap` | `bpf_redirect_map` | 51 |
| `bpfSkRedirectMap` | `bpf_sk_redirect_map` | 52 |
| `bpfRedirectNeigh` | `bpf_redirect_neigh` | 152 |
| `bpfRedirectPeer` | `bpf_redirect_peer` | 155 |
| `bpfFibLookup` | `bpf_fib_lookup` | 69 |
| `bpfCheckMtu` | `bpf_check_mtu` | 163 |

### XDP

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfXdpAdjustHead` | `bpf_xdp_adjust_head` | 44 |
| `bpfXdpAdjustMeta` | `bpf_xdp_adjust_meta` | 54 |
| `bpfXdpAdjustTail` | `bpf_xdp_adjust_tail` | 65 |
| `bpfXdpOutput` | `bpf_xdp_output` | 121 |

### Socket

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfGetSocketCookie` | `bpf_get_socket_cookie` | 46 |
| `bpfGetSocketUid` | `bpf_get_socket_uid` | 47 |
| `bpfSetsockopt` | `bpf_setsockopt` | 49 |
| `bpfGetsockopt` | `bpf_getsockopt` | 57 |
| `bpfBind` | `bpf_bind` | 64 |
| `bpfSkLookupTcp` | `bpf_sk_lookup_tcp` | 84 |
| `bpfSkLookupUdp` | `bpf_sk_lookup_udp` | 85 |
| `bpfSkRelease` | `bpf_sk_release` | 86 |

### Spin lock

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfSpinLock` | `bpf_spin_lock` | 93 |
| `bpfSpinUnlock` | `bpf_spin_unlock` | 94 |

### Storage

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfGetLocalStorage` | `bpf_get_local_storage` | 81 |
| `bpfSkStorageGet` | `bpf_sk_storage_get` | 107 |
| `bpfSkStorageDelete` | `bpf_sk_storage_delete` | 108 |
| `bpfTaskStorageGet` | `bpf_task_storage_get` | 156 |
| `bpfTaskStorageDelete` | `bpf_task_storage_delete` | 157 |
| `bpfCgrpStorageGet` | `bpf_cgrp_storage_get` | 210 |
| `bpfCgrpStorageDelete` | `bpf_cgrp_storage_delete` | 211 |

### Timer

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfTimerInit` | `bpf_timer_init` | 169 |
| `bpfTimerSetCallback` | `bpf_timer_set_callback` | 170 |
| `bpfTimerStart` | `bpf_timer_start` | 171 |
| `bpfTimerCancel` | `bpf_timer_cancel` | 172 |

### Tracing

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfGetStackid` | `bpf_get_stackid` | 27 |
| `bpfGetStack` | `bpf_get_stack` | 67 |
| `bpfGetFuncIp` | `bpf_get_func_ip` | 173 |
| `bpfGetAttachCookie` | `bpf_get_attach_cookie` | 174 |

### Tail call

| Go name | Kernel name | ID |
|---------|-------------|---:|
| `bpfTailCall` | `bpf_tail_call` | 12 |

For the upstream definition see the [kernel BPF header](https://github.com/torvalds/linux/blob/master/include/uapi/linux/bpf.h); the generated `internal/transform/bpfhelpers_gen.go` mirrors that table.

## CO-RE (Compile Once -- Run Everywhere)

CO-RE enables BPF programs to work across kernel versions without recompilation. Field offsets are resolved at load time via BTF relocations rather than hardcoded at compile time.

### Portable struct access

Declare a Go struct with the `bpfCore` prefix that lists the kernel fields you read. Only the field names and types matter; the order and the struct's size do not need to match the kernel:

```go
type bpfCoreTaskStruct struct {
    Pid        int32
    Tgid       int32
    RealParent *bpfCoreTaskStruct
}
```

Hold the kernel pointer in a typed variable and read each field by passing its address to `bpf_probe_read_kernel`. Each `&task.Field` is relocated by the BPF loader against the running kernel's BTF:

```go
task := (*bpfCoreTaskStruct)(bpfGetCurrentTask())
var pid int32
bpfProbeReadKernel(unsafe.Pointer(&pid), 4, unsafe.Pointer(&task.Pid))
```

Follow a pointer field the same way (`task->real_parent->tgid` in C):

```go
var parent *bpfCoreTaskStruct
bpfProbeReadKernel(unsafe.Pointer(&parent), 8, unsafe.Pointer(&task.RealParent))
var ppid int32
bpfProbeReadKernel(unsafe.Pointer(&ppid), 4, unsafe.Pointer(&parent.Tgid))
```

Do not copy the whole struct with one read (`bpfProbeReadKernel(&local, size, task)`): the stub's layout is not the kernel's, so the copy contains the wrong bytes. `tinybpf` emits `llvm.preserve.struct.access.index` intrinsics for each `bpfCore` field access and fails the build when an access has no type information to relocate against.

### Field naming convention

Go struct fields use CamelCase (`Pid`, `LoginUid`), but kernel structs use snake_case (`pid`, `login_uid`). The transform automatically converts field names in BTF metadata, treating a run of capitals as one word and keeping underscores:

| Go field | Kernel BTF |
|----------|-----------|
| `Pid` or `PID` | `pid` |
| `Tgid` | `tgid` |
| `LoginUid` or `LoginUID` | `login_uid` |
| `SkcV6Daddr` | `skc_v6_daddr` |
| `__data_loc_filename` | `__data_loc_filename` |

The struct type name is also converted: `bpfCoreTaskStruct` becomes `task_struct` in BTF (the `bpfCore` prefix is stripped and the remainder is converted to snake_case).

### Field and type existence checks

Check whether a field or type exists in the running kernel's BTF before accessing it:

```go
func bpfCoreFieldExists(field unsafe.Pointer) int32
func bpfCoreTypeExists(typePtr unsafe.Pointer) int32
```

Usage:

```go
if bpfCoreFieldExists(unsafe.Pointer(&task.Tgid)) != 0 {
    bpfProbeReadKernel(unsafe.Pointer(&ev.Tgid), 4, unsafe.Pointer(&task.Tgid))
}
```

These are compile-time relocation markers, not kernel helpers. `tinybpf` rewrites them to `llvm.bpf.preserve.field.info` and `llvm.bpf.preserve.type.info` intrinsics. The BPF loader resolves them to 0 or 1 at load time.

### CO-RE conventions

| Convention | Details |
|------------|---------|
| Struct prefix | `bpfCore` -- e.g. `bpfCoreTaskStruct`, `bpfCoreCredStruct` |
| Field names | CamelCase in Go, automatically converted to snake_case for kernel BTF |
| Activation | Automatic -- no flag needed, transforms are no-ops without `bpfCore*` types |
| Field exists | `bpfCoreFieldExists(unsafe.Pointer(&s.Field))` returns 1 if the field exists |
| Type exists | `bpfCoreTypeExists(unsafe.Pointer(&s))` returns 1 if the type exists |

## Common patterns

### Bounded loops

```go
var buf [16]byte
for i := 0; i < 16; i++ {
    buf[i] = 0
}
```

Runtime-variable bounds (`for i := 0; i < n; i++`) are rejected by the verifier.

### Fixed-size arrays instead of slices

```go
type event struct {
    Comm [16]byte
    PID  uint32
}
```

### Struct field access from context

The struct layout must exactly match the kernel's tracepoint or kprobe context. Check with `cat /sys/kernel/tracing/events/<category>/<event>/format`.

```go
type tpArgs struct {
    _         [16]byte // padding to match kernel layout
    Fd        int64
    Uservaddr uint64
}

//export my_program
func my_program(ctx unsafe.Pointer) int32 {
    args := (*tpArgs)(ctx)
    _ = args.Fd
    return 0
}
```

### Kprobe arguments and return values

A kprobe's context is the probed function's saved registers, `struct pt_regs`, which is laid out differently on each architecture. Declare one layout per architecture in files with a `GOARCH` suffix, which Go selects for the host architecture (or for `GOARCH` when set), as libbpf selects registers with `__TARGET_ARCH_*`:

```go
// ptregs_amd64.go
type ptRegs struct {
    R15, R14, R13, R12, Bp, Bx, R11, R10, R9, R8      uint64
    Ax, Cx, Dx, Si, Di, OrigAx, Ip, Cs, Flags, Sp, Ss uint64
}

func (r *ptRegs) parm2() uint64 { return r.Si } // PT_REGS_PARM2
func (r *ptRegs) rc() uint64    { return r.Ax } // PT_REGS_RC
```

```go
// ptregs_arm64.go
type ptRegs struct {
    Regs   [31]uint64
    Sp     uint64
    Pc     uint64
    Pstate uint64
}

func (r *ptRegs) parm2() uint64 { return r.Regs[1] }
func (r *ptRegs) rc() uint64    { return r.Regs[0] }
```

On amd64 the arguments are in `Di`, `Si`, `Dx`, `Cx`, `R8`; on arm64 in `Regs[0]` through `Regs[7]`. A kprobe and a kretprobe on the same function can share one object; see [`examples/kprobe`](../examples/kprobe/).

A uprobe on a Go function sees Go's register ABI instead: on amd64 the integer arguments are in `Ax`, `Bx`, `Cx`, `Di`, `Si`, `R8`, `R9`, `R10`, `R11` and the results start in `Ax`; on arm64 both use `Regs[0]` onward, as C does. Do not put uretprobes on Go functions: the kernel replaces the return address on the goroutine stack, and the Go runtime's stack unwinding fails on it. Attach a uprobe at each of the function's return instructions instead; see [`examples/uprobe`](../examples/uprobe/).

### Printing to the trace pipe

`bpf_trace_printk` takes a NUL-terminated format string and its size, which a Go string constant can supply:

```go
func bpfTracePrintk(format unsafe.Pointer, formatSize uint32, arg1, arg2, arg3 uint64) int64

// printk is bpf_printk for up to three arguments; format must end in \x00.
func printk(format string, arg1, arg2, arg3 uint64) {
    bpfTracePrintk(unsafe.Pointer(unsafe.StringData(format)), uint32(len(format)), arg1, arg2, arg3)
}

printk("pid = %d\n\x00", pid, 0, 0)
```

The format strings go in `.rodata.str1.1`, as C string literals do, and the output appears in `/sys/kernel/tracing/trace_pipe`. Without the trailing `\x00` the kernel rejects the call at run time.

### Reading user memory

Direct dereference of userspace pointers is rejected. Use `bpf_probe_read_user`:

```go
func bpfProbeReadUser(dst unsafe.Pointer, size uint32, src unsafe.Pointer) int64

var sa sockaddrIn
bpfProbeReadUser(unsafe.Pointer(&sa), uint32(unsafe.Sizeof(sa)), unsafe.Pointer(uintptr(args.Addr)))
```

### Map operations

Always nil-check the return of `bpf_map_lookup_elem` before dereferencing:

```go
var counters = bpfMapDef{Type: 2, KeySize: 4, ValueSize: 8, MaxEntries: 256}

func incrementCounter(idx uint32) {
    valPtr := bpfMapLookupElem(unsafe.Pointer(&counters), unsafe.Pointer(&idx))
    if valPtr != nil {
        val := (*uint64)(valPtr)
        *val++
    }
}
```

### Pinned maps

The default `bpfMapDef` shape (above) covers the common case. To pin a map
at `/sys/fs/bpf/<name>`, declare an extended struct that adds a `Pinning`
field and set it to `1` (`LIBBPF_PIN_BY_NAME`):

```go
type bpfMapDef struct {
    Type       uint32
    KeySize    uint32
    ValueSize  uint32
    MaxEntries uint32
    MapFlags   uint32
    Pinning    uint32 // 0 = none, 1 = LIBBPF_PIN_BY_NAME
}

var shared_state = bpfMapDef{
    Type: 1, KeySize: 4, ValueSize: 8, MaxEntries: 1024,
    Pinning: 1,
}
```

`tinybpf` recognizes `Pinning` (and `InnerMapFd`) as optional `bpfMapDef`
fields when present.

### Variables set by the loader

Package-level variables in package `main` become global variables the loader can set before the program is loaded, the Go equivalent of C's `const volatile` options. `tinybpf` places them in `.data` (or `.bss` when zero), drops the `main.` prefix from their names, and keeps every read a real load, so the value the loader sets is the value the program sees:

```go
const invalidUID = 0xFFFFFFFF

var targUID uint32 = invalidUID // set by the loader; checked in the kernel

//export execve_enter
func execve_enter(ctx unsafe.Pointer) int32 {
    if targUID != invalidUID && targUID != uint32(bpfGetCurrentUidGid()) {
        return 0
    }
    // ...
}
```

Set them with the `LoadWith` function that `tinybpf generate` emits, which passes the object's program, map, and variable specs to a function before loading:

```go
objs, err := loader.LoadWith(objectPath, func(specs *loader.Specs) error {
    return specs.TargUID.Set(uint32(uid))
})
```

Without the generated loader, set them through `CollectionSpec.Variables["targUID"]` in `cilium/ebpf`. Variables in other packages are not exported.

## kfuncs (kernel functions)

Modern kernel extensions beyond the 211-helper set use **kfuncs** -- kernel functions resolved via BTF at load time. tinybpf provides basic kfunc support through a naming convention.

Declare a kfunc with the `bpfKfunc` prefix:

```go
func bpfKfuncBpfCastToKernCtx(ctx unsafe.Pointer) unsafe.Pointer
```

The transform pipeline preserves kfunc extern declarations (instead of rewriting them to helper IDs). The BPF loader resolves them via BTF at load time.

| Convention | Details |
|------------|---------|
| Prefix | `bpfKfunc` -- e.g. `bpfKfuncBpfCastToKernCtx` |
| Name | The kfunc's name in camel case after the prefix; a run of capitals is one word, so `bpfKfuncBpfTaskFromPID` also names `bpf_task_from_pid`. Underscores are kept, for names camel case cannot express, such as two single-letter words in a row (`bpfKfuncBpf_x_y` names `bpf_x_y`) |
| Resolution | Handled by the BPF loader (cilium/ebpf, libbpf) via kernel BTF |

**Note:** kfunc support is basic -- extern preservation and prefix stripping. The loader must support BTF-based kfunc resolution.

### Build requirements for kfuncs

- **No flag needed.** `llc` emits `.BTF` from TinyGo's debug info, but TinyGo
  emits no debug info for extern-only declarations, so the kfuncs themselves
  are missing. `tinybpf` adds an extern `FUNC` entry for each kfunc, copied
  from the kernel's BTF, and lists them in a `.ksyms` `DATASEC` as clang does.
  libbpf refuses to open an object without both.
- **Build on Linux.** Kfunc augmentation reads the kernel's BTF from
  `/sys/kernel/btf/vmlinux`. On macOS or any host without that file,
  augmentation is skipped (with a notice under `--verbose`) and the resulting
  object will not load on a Linux target that expects the kfunc.

## Known limitations

### Build / host limits

- **LLVM version must be >= TinyGo's bundled LLVM.** TinyGo 0.44.x bundles LLVM 22. See [LLVM version mismatch](troubleshooting.md#llvm-version-mismatch) for distro-specific install notes (e.g. Ubuntu 24.04 ships LLVM 18 by default).
- **macOS: compile only.** The build pipeline works on macOS, but loading programs into the kernel requires Linux.

### Design limits

- **struct_ops programs are not supported.** BPF struct_ops require function pointers as struct members, which Go/TinyGo cannot express. This is a fundamental language limitation.
- **Iterator programs (`iter/`) are not supported.** BPF iterators rely on iterator-specific context struct handling and `bpf_iter_*` kfunc sequencing that tinybpf does not implement. Passing `--program-type iter` or an `iter/` section is rejected with an explicit error. Not implemented; use C + libbpf for iterators.
- **Stack usage is estimated, not exact.** tinybpf warns when `alloca` instructions approach the 512-byte BPF stack limit, but the estimate does not account for register spills or call frame overhead. The BPF verifier is the authoritative check.

