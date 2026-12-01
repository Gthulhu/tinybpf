package bpf

// MapDef defines a BPF map. Declare a package-level variable of this type in package main, and tinybpf emits it as
// a map in the object's .maps section, named after the variable, as a C program declares a struct with __uint
// fields in SEC(".maps"):
//
//	var counts = bpf.MapDef{Type: bpf.MapTypeHash, KeySize: 4, ValueSize: 8, MaxEntries: 1024}
//
// Pass a map to a helper by address: bpf.MapLookupElem(unsafe.Pointer(&counts), unsafe.Pointer(&key)).
type MapDef struct {
	Type       uint32 // a MapType constant
	KeySize    uint32
	ValueSize  uint32
	MaxEntries uint32
	MapFlags   uint32
	Pinning    uint32 // PinByName pins the map in the BPF filesystem under its name
}

// MapOf defines a BPF map whose key type is K and value type is V, which the object's BTF describes, as a C map
// definition's __type(key, K) and __type(value, V) do. The loader takes the key and value sizes from them. Declare a
// package-level variable of an instantiation of it in package main, and pass it to helpers by address, as a MapDef:
//
//	var priorityTasks = bpf.MapOf[uint32, uint64]{Type: bpf.MapTypeHash, MaxEntries: 4096}
//
// Some maps need their types: task, inode, socket, and cgroup storage, and a map whose value holds a field the kernel
// manages, a struct bpf_timer, bpf_spin_lock, or a referenced kernel pointer (C's __kptr). A struct member of a bpfCore
// type is the kernel struct of its name (a bpfCoreBpfTimer is a struct bpf_timer, and needs its size and alignment),
// and a pointer member to a struct type named bpfKptr and the kernel struct's name, such as
//
//	type bpfKptrBpfCpumask struct{}
//
// is a referenced kernel pointer to that struct, struct bpf_cpumask __kptr *, which helpers such as bpf.KptrXchg take
// the member's address to exchange.
type MapOf[K, V any] struct {
	Type       uint32 // a MapType constant
	MaxEntries uint32
	MapFlags   uint32
	Pinning    uint32 // PinByName pins the map in the BPF filesystem under its name

	// tinybpf reads key's and value's debug types for the map's BTF; the program never uses them.
	key   *K //nolint:unused // see above
	value *V //nolint:unused // see above
}

// Values for MapDef.Pinning, from libbpf's enum libbpf_pin_type.
const (
	PinNone   = 0
	PinByName = 1
)

// Flags for MapUpdateElem, from include/uapi/linux/bpf.h.
const (
	Any     = 0 // BPF_ANY: create the element or update it
	NoExist = 1 // BPF_NOEXIST: create the element only if it does not exist
	Exist   = 2 // BPF_EXIST: update the element only if it exists
	FLock   = 4 // BPF_F_LOCK: update an element that holds a bpf_spin_lock under the lock
)

// Flags for MapDef.MapFlags and MapOf.MapFlags, from include/uapi/linux/bpf.h.
const (
	FNoPrealloc  = 1 << 0  // BPF_F_NO_PREALLOC: allocate elements on update; required by task, inode, and sk storage
	FNoCommonLRU = 1 << 1  // BPF_F_NO_COMMON_LRU: an LRU list per CPU
	FNumaNode    = 1 << 2  // BPF_F_NUMA_NODE: allocate on a NUMA node
	FRdonlyProg  = 1 << 7  // BPF_F_RDONLY_PROG: read-only for programs
	FWronlyProg  = 1 << 8  // BPF_F_WRONLY_PROG: write-only for programs
	FMmapable    = 1 << 10 // BPF_F_MMAPABLE: an array userspace can mmap
)

// Flags for TaskStorageGet, InodeStorageGet, SkStorageGet, and CgrpStorageGet, from include/uapi/linux/bpf.h.
const (
	LocalStorageGetFCreate = 1 // BPF_LOCAL_STORAGE_GET_F_CREATE: create the element if it does not exist
)

// Flags for GetStack, GetStackid, and PerfEventOutput, from include/uapi/linux/bpf.h.
const (
	FUserStack    = 1 << 8     // BPF_F_USER_STACK: the user stack rather than the kernel's
	FFastStackCmp = 1 << 9     // BPF_F_FAST_STACK_CMP: compare stacks by hash only
	FReuseStackID = 1 << 10    // BPF_F_REUSE_STACKID: replace a colliding stack
	FUserBuildID  = 1 << 11    // BPF_F_USER_BUILD_ID: build IDs and offsets rather than addresses
	FIndexMask    = 0xffffffff // BPF_F_INDEX_MASK: the CPU index bits of the flags
	FCurrentCPU   = FIndexMask // BPF_F_CURRENT_CPU: the current CPU's perf event
)

// Flags for RingbufOutput, RingbufSubmit, and RingbufDiscard, from include/uapi/linux/bpf.h.
const (
	RingbufNoWakeup    = 1 << 0 // BPF_RB_NO_WAKEUP: do not wake up the consumer
	RingbufForceWakeup = 1 << 1 // BPF_RB_FORCE_WAKEUP: wake up the consumer
)

// XDP program results, from enum xdp_action.
const (
	XDPAborted  = 0
	XDPDrop     = 1
	XDPPass     = 2
	XDPTx       = 3
	XDPRedirect = 4
)

// TC program results, from include/uapi/linux/pkt_cls.h.
const (
	TCActUnspec     = -1
	TCActOK         = 0
	TCActReclassify = 1
	TCActShot       = 2
	TCActPipe       = 3
	TCActStolen     = 4
	TCActQueued     = 5
	TCActRepeat     = 6
	TCActRedirect   = 7
)
