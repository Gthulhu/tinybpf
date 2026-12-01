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
- `sync/atomic` adds, loads, and stores, and the methods of its typed values such as `atomic.Uint64`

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

A BPF program needs a map definition, helper calls, and an exported entry point. The `bpf` package, `github.com/kyleseneker/tinybpf/bpf`, provides the helpers, map definitions, and register layouts, as `bpf_helpers.h` and `bpf_tracing.h` do for C:

```go
//go:build tinygo

package main

import (
    "unsafe"

    "github.com/kyleseneker/tinybpf/bpf"
)

var events = bpf.MapDef{Type: bpf.MapTypeRingbuf, MaxEntries: 1 << 24}

//export my_program
func my_program(ctx unsafe.Pointer) int32 {
    pid := uint32(bpf.GetCurrentPidTgid() >> 32)
    _ = pid
    return 0
}

func main() {}
```

### Conventions

| Convention | Details |
|------------|---------|
| Build tag | `//go:build tinygo` -- add a `_stub.go` with `//go:build !tinygo` for IDE compatibility |
| Entry points | `//export funcname` (not `//go:export`) |
| Helpers | `bpf.Xxx` from the `bpf` package; see [BPF helpers](#bpf-helpers) |
| Maps | Package-level `bpf.MapDef` variables in package `main`; see [Map definitions](#map-definitions) |
| Compilation | `tinygo build -gc=none -scheduler=none -panic=trap -opt=0` |

### TinyGo features used

| Feature | Purpose |
|---------|---------|
| `//export` | Prevents dead code elimination of entry points |
| Functions without a body | External declarations that tinybpf rewrites by name to BPF helper calls, CO-RE intrinsics, and kfunc calls |
| `-gc=none -scheduler=none -panic=trap -opt=0` | Eliminates runtime and replaces panics with trap; `-opt=0` leaves optimization to tinybpf's `opt` stage so `bpfCore` field accesses stay typed for CO-RE |

## Map definitions

Declare each map as a package-level `bpf.MapDef` variable in package `main`. `tinybpf` emits it in the `.maps` section with the BTF map definition libbpf and cilium/ebpf expect, named after the variable, as a C program declares a struct with `__uint` fields in `SEC(".maps")`:

```go
var counts = bpf.MapDef{Type: bpf.MapTypeHash, KeySize: 4, ValueSize: 8, MaxEntries: 1024}
```

`Type` takes a `bpf.MapType` constant, generated from `enum bpf_map_type`. Common ones:

| Constant | Use |
|----------|-----|
| `bpf.MapTypeHash` | Key-value store |
| `bpf.MapTypeArray` | Fixed-size integer-indexed array |
| `bpf.MapTypeProgArray` | Tail call program array |
| `bpf.MapTypePerfEventArray` | Per-CPU perf event output |
| `bpf.MapTypePerCPUHash`, `bpf.MapTypePerCPUArray` | Per-CPU hash map and array |
| `bpf.MapTypeLRUHash` | LRU hash map |
| `bpf.MapTypeLPMTrie` | Longest prefix match (IP routing) |
| `bpf.MapTypeArrayOfMaps`, `bpf.MapTypeHashOfMaps` | Maps of inner maps |
| `bpf.MapTypeRingbuf` | Lock-free ring buffer |

Without the package, declare the struct yourself as `bpfMapDef` in package `main`, with the same fields.

### Typed maps

`bpf.MapOf[K, V]` defines a map whose key and value types the object's BTF describes, as C's `__type(key, K)` and
`__type(value, V)` do; the loader takes the key and value sizes from them:

```go
var priorityTasks = bpf.MapOf[uint32, uint64]{Type: bpf.MapTypeHash, MaxEntries: 4096}
```

Some maps need their types: task, inode, socket, and cgroup storage, and a map whose value holds a field the kernel
manages. In the value, a struct member of a `bpfCore` type is the kernel struct of that name, such as a
`bpfCoreBpfTimer` for `struct bpf_timer`, and a pointer to a struct type named `bpfKptr` and the kernel struct's name
is a referenced kernel pointer, C's `__kptr`:

```go
type bpfKptrBpfCpumask struct{}            // struct bpf_cpumask __kptr *
type bpfCoreBpfTimer struct{ _ [2]uint64 } // struct bpf_timer

type taskCtx struct {
    Cpumask *bpfKptrBpfCpumask
    Timer   bpfCoreBpfTimer
    StartTs uint64
}

var taskCtxStor = bpf.MapOf[int32, taskCtx]{Type: bpf.MapTypeTaskStorage, MapFlags: bpf.FNoPrealloc}

// ...
old := bpf.KptrXchg(unsafe.Pointer(&tctx.Cpumask), mask)
```

A `bpfCore` struct used this way needs the kernel struct's size and alignment; the kernel matches a kptr's struct by
name only.

## BPF helpers

The `bpf` package declares every BPF helper as a Go function named after it in camel case, with Go's spelling of initialisms: `bpf.MapLookupElem` for `bpf_map_lookup_elem`, `bpf.GetCurrentUIDGID` for `bpf_get_current_uid_gid`. Each has the C prototype's types, with every pointer as `unsafe.Pointer`, and the first sentence of the kernel's description as its doc. All 211 helpers of kernel v6.18 are declared, generated from `include/uapi/linux/bpf.h` (`bpf/helpers.go`); the helper list is frozen, and newer kernel features are kfuncs. The ones most programs use:

| Purpose | Helpers |
|---------|---------|
| Maps | `MapLookupElem`, `MapUpdateElem`, `MapDeleteElem` |
| Events to userspace | `RingbufReserve`, `RingbufSubmit`, `RingbufOutput`, `PerfEventOutput` |
| Current task | `GetCurrentPidTgid`, `GetCurrentUIDGID`, `GetCurrentComm`, `GetCurrentTask` |
| Memory | `ProbeReadKernel`, `ProbeReadKernelStr`, `ProbeReadUser`, `ProbeReadUserStr` |
| Time and stacks | `KtimeGetNs`, `GetStack`, `GetStackid` |
| Output | `Printk` (see [Printing to the trace pipe](#printing-to-the-trace-pipe)), `TracePrintk` |
| Networking | `SkbLoadBytes`, `SkbStoreBytes`, `L3CsumReplace`, `L4CsumReplace`, `Redirect` |
| Control flow | `TailCall`, `Loop` |

Pass a map to a helper by address, and convert addresses the kernel returns as integers, as C casts them:

```go
val := bpf.MapLookupElem(unsafe.Pointer(&counts), unsafe.Pointer(&key))
task := (*bpfCoreTaskStruct)(unsafe.Pointer(uintptr(bpf.GetCurrentTask())))
```

`bpf.Htons`, `bpf.Ntohs`, `bpf.Htonl`, and `bpf.Ntohl` convert byte order, as `bpf_endian.h` does in C. The package also has the flags helpers take (`bpf.Any`, `bpf.NoExist`, `bpf.FUserStack`, `bpf.FCurrentCPU`, ...) and XDP and TC results (`bpf.XDPPass`, `bpf.TCActShot`, ...). Its helpers work only in programs `tinybpf` builds; under the standard Go toolchain they panic, so `go vet` and gopls can still load the package.

Without the package, declare a helper in package `main` as a function without a body named `bpf` plus the helper's name in camel case, such as `func bpfGetCurrentPidTgid() uint64`. Case and underscores are ignored, so `bpfGetCurrentUIDGID` and `bpf_get_current_uid_gid` also work. An unknown helper name fails the build with a suggestion.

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
task := (*bpfCoreTaskStruct)(unsafe.Pointer(uintptr(bpf.GetCurrentTask())))
var pid int32
bpf.ProbeReadKernel(unsafe.Pointer(&pid), 4, unsafe.Pointer(&task.Pid))
```

Follow a pointer field the same way (`task->real_parent->tgid` in C):

```go
var parent *bpfCoreTaskStruct
bpf.ProbeReadKernel(unsafe.Pointer(&parent), 8, unsafe.Pointer(&task.RealParent))
var ppid int32
bpf.ProbeReadKernel(unsafe.Pointer(&ppid), 4, unsafe.Pointer(&parent.Tgid))
```

Do not copy the whole struct with one read (`bpf.ProbeReadKernel(&local, size, task)`): the stub's layout is not the kernel's, so the copy contains the wrong bytes. `tinybpf` emits `llvm.preserve.struct.access.index` intrinsics for each `bpfCore` field access and fails the build when an access has no type information to relocate against.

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

### Enum fields

CO-RE matches a kernel field of enum type only against a local enum of the same name, so a field declared as a plain
integer fails to relocate ("failed to resolve CO-RE relocation") when the kernel's is an enum. Declare the field with
an integer type named `bpfCore` and the enum's name; tinybpf describes it in BTF as that enum, as C's vmlinux.h does:

```go
type bpfCoreScxExitKind int32 // enum scx_exit_kind

type bpfCoreScxExitInfo struct {
    Kind     bpfCoreScxExitKind
    ExitCode int64
}
```

The enum has no enumerators; only its name and size matter for relocation.

### Field and type existence checks

Check whether a field or type exists in the running kernel's BTF before accessing it. Declare these two in package `main`:

```go
func bpfCoreFieldExists(field unsafe.Pointer) int32
func bpfCoreTypeExists(typePtr unsafe.Pointer) int32
```

Usage:

```go
if bpfCoreFieldExists(unsafe.Pointer(&task.Tgid)) != 0 {
    bpf.ProbeReadKernel(unsafe.Pointer(&ev.Tgid), 4, unsafe.Pointer(&task.Tgid))
}
```

`bpfCoreTypeExists` takes the address of a package-level variable of the `bpfCore` type to check, whose debug info
names the type (a local variable passed by address becomes untyped memory):

```go
type bpfCoreScxBpfDsqInsertVtimeArgs struct{ DsqID uint64 }

var dsqInsertVtimeArgsType bpfCoreScxBpfDsqInsertVtimeArgs

if bpfCoreTypeExists(unsafe.Pointer(&dsqInsertVtimeArgsType)) != 0 {
    // the kernel has struct scx_bpf_dsq_insert_vtime_args (Linux 6.19+)
}
```

These are compile-time relocation markers, not kernel helpers. `tinybpf` rewrites them to `llvm.bpf.preserve.field.info` and `llvm.bpf.preserve.type.info` intrinsics. The BPF loader resolves them to 0 or 1 at load time.

### CO-RE conventions

| Convention | Details |
|------------|---------|
| Struct prefix | `bpfCore` -- e.g. `bpfCoreTaskStruct`, `bpfCoreCredStruct` |
| Enum types | An integer type named `bpfCore` and the enum, e.g. `type bpfCoreScxExitKind int32` for `enum scx_exit_kind` |
| Field names | CamelCase in Go, automatically converted to snake_case for kernel BTF |
| Activation | Automatic -- no flag needed, transforms are no-ops without `bpfCore*` types |
| Field exists | `bpfCoreFieldExists(unsafe.Pointer(&s.Field))` returns 1 if the field exists |
| Type exists | `bpfCoreTypeExists(unsafe.Pointer(&v))`, `v` a package-level variable of the type, returns 1 if the type exists |

## Common patterns

### Bounded loops

```go
var buf [16]byte
for i := 0; i < 16; i++ {
    buf[i] = 0
}
```

Runtime-variable bounds (`for i := 0; i < n; i++`) are rejected by the verifier. For a bound known only at run
time, call a function for each index with `bpf.Loop` (see [Callbacks](#callbacks)).

### Callbacks

Helpers such as `bpf_loop`, `bpf_timer_set_callback`, `bpf_for_each_map_elem`, and `bpf_user_ringbuf_drain` call
a function of the program. Pass it with `bpf.Callback`, as C passes a static function's name:

```go
func addIndex(index uint64, ctx unsafe.Pointer) int64 {
    *(*uint64)(ctx) += index
    return 0 // 1 stops the loop
}

//export probe
func probe(ctx unsafe.Pointer) int32 {
    var sum uint64
    bpf.Loop(nrCPUs, bpf.Callback(addIndex), unsafe.Pointer(&sum), 0)
    // ...
}
```

The function is a package-level function whose parameters are the callback's, each pointer an `unsafe.Pointer` and
each integer a 64-bit one, and whose result is an `int64`: `bpf.Loop` calls `func(index uint64, ctx
unsafe.Pointer) int64`, `bpf.TimerSetCallback` `func(m, key, value unsafe.Pointer) int64`, `bpf.ForEachMapElem`
`func(m, key, value, ctx unsafe.Pointer) int64`, and `bpf.UserRingbufDrain` `func(dynptr, ctx unsafe.Pointer)
int64`. tinybpf replaces the call with the function's address, which the loader turns into a reference to the
function, a subprogram of the program.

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

A kprobe's context is the probed function's saved registers, `struct pt_regs`, which is laid out differently on each architecture. `bpf.PtRegs` has the layout for the architecture being built for, amd64 or arm64 (the host's, or `GOARCH` when set), as libbpf selects registers with `__TARGET_ARCH_*`, with accessors in place of libbpf's macros:

```go
//export do_unlinkat
func do_unlinkat(ctx unsafe.Pointer) int32 {
    regs := (*bpf.PtRegs)(ctx)
    name := regs.Parm2() // PT_REGS_PARM2
    // ...
}

//export do_unlinkat_exit
func do_unlinkat_exit(ctx unsafe.Pointer) int32 {
    ret := int64(int32((*bpf.PtRegs)(ctx).Ret())) // PT_REGS_RC, as the int the function returns
    // ...
}
```

`Parm1` through `Parm5` return a C function's arguments and `Ret` its return value; the registers are also fields, such as `Di` and `Si` on amd64 and `Regs[0]` onward on arm64. A kprobe and a kretprobe on the same function can share one object; see [`examples/kprobe`](../examples/kprobe/).

A kprobe on a system call's function, such as `__x64_sys_execve`, which a `ksyscall/execve` section names and cilium/ebpf's `link.Kprobe("sys_execve", ...)` attaches to, sees that function's registers, whose only argument is a pointer to the registers the system call was made with. `SyscallParm1` through `SyscallParm5` read the system call's arguments through that pointer, as libbpf's `BPF_KPROBE_SYSCALL` does, with `bpf_probe_read_kernel` and the system call's own registers (R10 for the fourth argument on amd64, `orig_x0` for the first on arm64); see [`examples/attach-types`](../examples/attach-types/).

A uprobe on a Go function sees Go's register ABI instead: `GoArg1` through `GoArg5` return its integer arguments (RAX, RBX, RCX, RDI, RSI on amd64; X0 onward on arm64, as in C), and `GoResult` its first result. Do not put uretprobes on Go functions: the kernel replaces the return address on the goroutine stack, and the Go runtime's stack unwinding fails on it. Attach a uprobe at each of the function's return instructions instead, where `GoResult` holds the result; see [`examples/uprobe`](../examples/uprobe/).

### Printing to the trace pipe

`bpf.Printk` is libbpf's `bpf_printk` for up to three arguments. The format is a string constant that ends in the NUL byte the kernel requires:

```go
bpf.Printk("pid = %d, ret = %d\n\x00", pid, uint64(ret), 0)
```

The format strings go in `.rodata.str1.1`, as C string literals do, and the output appears in `/sys/kernel/tracing/trace_pipe`. Without the trailing `\x00` the kernel rejects the call at run time.

### Reading user memory

Direct dereference of userspace pointers is rejected. Use `bpf.ProbeReadUser`:

```go
var sa sockaddrIn
bpf.ProbeReadUser(unsafe.Pointer(&sa), uint32(unsafe.Sizeof(sa)), unsafe.Pointer(uintptr(args.Addr)))
```

### Map operations

Always nil-check the result of `bpf.MapLookupElem` before dereferencing it:

```go
var counters = bpf.MapDef{Type: bpf.MapTypeArray, KeySize: 4, ValueSize: 8, MaxEntries: 256}

func incrementCounter(idx uint32) {
    valPtr := bpf.MapLookupElem(unsafe.Pointer(&counters), unsafe.Pointer(&idx))
    if valPtr != nil {
        atomic.AddUint64((*uint64)(valPtr), 1)
    }
}
```

A program runs on every CPU at once, so update shared values with `sync/atomic`, as C programs use `__sync_fetch_and_add`, `READ_ONCE`, and `WRITE_ONCE`:

| Go | Compiles to | Kernel |
|----|-------------|--------|
| `atomic.AddUint32`, `atomic.AddUint64`, `atomic.Uint64.Add`, ... with the result unused | BPF's atomic add | Every supported kernel |
| The same with the result used | BPF's fetching atomic add | 5.12 |
| `atomic.LoadUint32`, `atomic.StoreUint64`, `atomic.Uint64.Load`, ... | A volatile load or store, like `READ_ONCE` and `WRITE_ONCE` | Every supported kernel |
| `atomic.CompareAndSwapUint32`, `atomic.SwapUint64`, ... | BPF's `cmpxchg` and `xchg` | 5.12 |

Go's atomics are sequentially consistent, but BPF before Linux 6.15 has no instructions that order other memory accesses, so loads and stores do not, as `READ_ONCE` and `WRITE_ONCE` do not in C. Each is still a single instruction, which no other CPU sees half done.

### Pinned maps

To pin a map at `/sys/fs/bpf/<name>`, set `Pinning` to `bpf.PinByName`:

```go
var shared_state = bpf.MapDef{
    Type: bpf.MapTypeHash, KeySize: 4, ValueSize: 8, MaxEntries: 1024,
    Pinning: bpf.PinByName,
}
```

### Variables set by the loader

Package-level variables in package `main` become global variables the loader can set before the program is loaded, as C programs use `const volatile` options. `tinybpf` places them in `.data` (or `.bss` when zero), drops the `main.` prefix from their names, and keeps every read a real load, so the value the loader sets is the value the program sees. Unlike C's `const volatile` options, which libbpf places in read-only `.rodata`, they stay writable, so the verifier does not treat their values as constants: it checks both sides of a branch on one, and a loop bound or array size the verifier must know has to be a Go `const`:

```go
const invalidUID = 0xFFFFFFFF

var targUID uint32 = invalidUID // set by the loader; checked in the kernel

//export execve_enter
func execve_enter(ctx unsafe.Pointer) int32 {
    if targUID != invalidUID && targUID != uint32(bpf.GetCurrentUIDGID()) {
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

To have the verifier treat a variable as a constant, as C's `const volatile` options in `.rodata` are, place it in
`.rodata` with a `//go:section` directive. The loader still sets it before loading, then freezes the map, so the
verifier knows its value and removes the branches it rules out, such as the code of a mode the loader turned off;
the program must not write it:

```go
//go:section .rodata
var kernelMode bool // set by the loader; read-only in the kernel
```

A directive can also give a variable a section of its own under `.data`, `.bss`, or `.rodata`, such as
`.data.dump`, which libbpf and cilium/ebpf load as a map of its own, as C's `SEC(".data.dump")` does.

### struct_ops maps

A struct_ops map sets the members of a kernel struct of operations, such as a sched_ext scheduler's `struct sched_ext_ops`, and registers it with the kernel. In C it is a variable of the kernel's struct type in the `.struct_ops.link` section. In Go, declare the struct with the `bpfCore` prefix, which names it after the kernel's (`bpfCoreSchedExtOps` for `sched_ext_ops`, its members in snake_case), and pass the variable's address to `bpf.StructOps` in `main`:

```go
type bpfCoreSchedExtOps struct {
    Name [128]byte
}

var minimalSched = bpfCoreSchedExtOps{Name: [128]byte{'m', 'i', 'n', 'i', 'm', 'a', 'l'}}

func main() {
    bpf.StructOps(unsafe.Pointer(&minimalSched))
}
```

TinyGo keeps a package-level variable only if code takes its address, which no program does for a struct_ops map; tinybpf removes `main` and the call and places the variable in `.struct_ops.link`. The loader copies each member into the kernel's struct by name, so the Go struct lists only the members it sets, and an object can hold struct_ops maps without any program. The generated loader has the map in `Maps`; attach it with cilium/ebpf's `link.AttachStructOps`. See [`examples/sched_ext`](../examples/sched_ext/).

An operation is a member of type `func(ctx unsafe.Pointer) int32`, set to a package-level function:

```go
type bpfCoreSchedExtOps struct {
    Running func(ctx unsafe.Pointer) int32
    Name    [128]byte
}

func countRunning(ctx unsafe.Pointer) int32 {
    p := (*runningArgs)(ctx).P // running(struct task_struct *p): one 8-byte slot per argument
    // ...
    return 0
}

var countingSched = bpfCoreSchedExtOps{Running: countRunning, Name: [128]byte{'c', 'o', 'u', 'n', 't', 'i', 'n', 'g'}}
```

tinybpf makes each function a struct_ops program, in section `struct_ops/<name>` with the `main.` prefix dropped, and the member a pointer to it, as a C variable holds `.running = (void *)count_running`. The loader loads the program for the operation of the member's name. Its context holds the operation's arguments as an fentry program's does, and it returns the operation's result, or 0 for an operation without one. See [`examples/sched_ext_counter`](../examples/sched_ext_counter/).

An operation that may sleep, such as sched_ext's `init`, which creates dispatch queues with
`scx_bpf_create_dsq`, is a sleepable program, as C's `BPF_STRUCT_OPS_SLEEPABLE` declares one. Place its function in
`struct_ops.s` with a `//go:section` directive, and tinybpf puts it in section `struct_ops.s/<name>`:

```go
//go:section struct_ops.s
func schedInit(ctx unsafe.Pointer) int32 {
    return int32(bpfKfuncScxBpfCreateDsq(sharedDSQ, -1))
}
```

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

### Optional kfuncs

A kfunc that only some kernels have, such as one added in a later release,
can be called behind a check that the running kernel has it, as C programs
check a `__weak` extern with `bpf_ksym_exists`:

```go
func bpfKfuncScxBpfNow() uint64

func now() uint64 {
    if bpf.KsymExists(bpfKfuncScxBpfNow) {
        return bpfKfuncScxBpfNow()
    }
    return bpf.KtimeGetNs()
}
```

`bpf.KsymExists` declares the kfunc a weak extern. The loader (libbpf or
cilium/ebpf) resolves its address to 0 on a kernel without it, and the
verifier removes the code the check guards, so the program loads there. A
kfunc with a flavor (see below) is weak too, as C's compat headers declare
them `__weak`, so the last of several versions can be called without a
check, as C's fallbacks are. A weak
kfunc that the kernel BTF the object is built with lacks is declared from its
Go parameter and result types; a loader treats it as missing on a kernel whose
prototype differs.

### Kernel variables

A `//go:extern` directive declares a variable the loader resolves against the kernel, as C's `__kconfig` and
`__ksym` externs are. One named `CONFIG_` or `LINUX_` is a Kconfig option, which reads as its value and 0 when the
kernel lacks it; any other is a variable of the kernel's, such as a per-CPU one whose address `bpf.PerCPUPtr` takes,
whose address is nil when the kernel lacks it, which `bpf.KsymExists` checks:

```go
//go:extern CONFIG_PREEMPT_RCU
var CONFIG_PREEMPT_RCU bool

//go:extern sd_llc_id
var sd_llc_id int32 // DECLARE_PER_CPU(int, sd_llc_id)

func llcID(cpu uint32) int32 {
    if !bpf.KsymExists(&sd_llc_id) {
        return -2 // -ENOENT
    }
    p := bpf.PerCPUPtr(unsafe.Pointer(&sd_llc_id), cpu)
    if p == nil {
        return -22 // -EINVAL
    }
    return *(*int32)(p)
}
```

Each is weak, as C's `__weak`, and declared as a bool, an integer, or an array of bytes. libbpf loads both kinds;
cilium/ebpf v0.22 loads neither weak Kconfig options nor typed kernel variables.

### Build requirements for kfuncs

- **No flag needed.** `llc` emits `.BTF` from TinyGo's debug info, but TinyGo
  emits no debug info for extern-only declarations, so the kfuncs themselves
  would be missing; libbpf refuses to open an object without them. `tinybpf`
  declares each kfunc as clang declares a `__ksym` extern: in the `.ksyms`
  section, with debug info for the kernel's prototype, copied from the kernel's
  BTF. `llc` then emits the extern `FUNC` entries and the `.ksyms` `DATASEC`
  with the rest of the object's BTF, which keeps the type IDs and strings that
  `.BTF.ext`'s function, line, and CO-RE records refer to valid.
- **Build on Linux, or pass the target's BTF.** Kfunc augmentation reads the
  kernel's BTF from `/sys/kernel/btf/vmlinux`. On macOS or any host without that
  file, augmentation is skipped (with a notice under `--verbose`) and the
  resulting object will not load on a Linux target that expects the kfunc. To
  build for a kernel other than the host's, such as one with sched_ext when the
  host's has none, pass `--kernel-btf` (or `build.kernel_btf`) a copy of the
  target's `/sys/kernel/btf/vmlinux` or a vmlinux ELF with a `.BTF` section.
- **Flavors.** A kfunc name with a `___` suffix, such as
  `bpfKfuncScxBpfDsqInsert___v2` for `scx_bpf_dsq_insert___v2`, names another
  version of the kernel's kfunc without the suffix, as C's compat headers
  declare `scx_bpf_dsq_insert___v2 __ksym`. It gets that kfunc's signature,
  fitted to the Go declaration: a parameter or result whose Go type does not
  fit the kernel's, or that the kernel's version lacks, gets the Go type's own.
  The suffix stays in the object, and libbpf strips it when it resolves the
  kfunc; cilium/ebpf does not.

## Known limitations

### Build / host limits

- **LLVM version must be >= TinyGo's bundled LLVM.** TinyGo 0.44.x bundles LLVM 22. See [LLVM version mismatch](troubleshooting.md#llvm-version-mismatch) for distro-specific install notes (e.g. Ubuntu 24.04 ships LLVM 18 by default).
- **macOS: compile only.** The build pipeline works on macOS, but loading programs into the kernel requires Linux.

### Design limits

- **Iterator programs (`iter/`) are not supported.** BPF iterators rely on iterator-specific context struct handling and `bpf_iter_*` kfunc sequencing that tinybpf does not implement. Passing `--program-type iter` or an `iter/` section is rejected with an explicit error. Not implemented; use C + libbpf for iterators.
- **Stack usage is estimated, not exact.** tinybpf warns when `alloca` instructions approach the 512-byte BPF stack limit, but the estimate does not account for register spills or call frame overhead. The BPF verifier is the authoritative check.

