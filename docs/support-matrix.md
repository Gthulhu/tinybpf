# Support Matrix

Tested versions for `tinybpf`. This page is the canonical prerequisites list; other docs link here.

## Toolchain

| Dependency | Versions | Required | Purpose |
|------------|----------|----------|---------|
| Go | 1.24.x, 1.25.x | Yes | Build `tinybpf` and userspace loaders |
| TinyGo | 0.40.x [^tinygo-patch] | Yes | Compile Go to LLVM IR (bundles LLVM 20) |
| `llvm-link` | 20, 21, 22 | Yes | Link IR modules |
| `opt` | 20, 21, 22 | Yes | Optimization pass pipeline |
| `llc` | 20, 21, 22 | Yes | BPF code generation |
| `llvm-ar` | 20, 21, 22 | For `.a` inputs | Expand archive inputs |
| `llvm-objcopy` | 20, 21, 22 | For `.o` inputs and kfunc BTF augmentation | Extract embedded bitcode; rewrite `.BTF` section |
| `pahole` | recent | For `--btf` | BTF metadata injection |
| `bpftool` | 7.4.0 | Optional | Verifier debugging on Linux; required for the project's e2e and CI workflows, not for end users |

System LLVM must be >= TinyGo's bundled major version. TinyGo 0.40.x emits
LLVM 20 IR; LLVM 18/19 cannot parse it. LLVM 20, 21, and 22 are
forward-compatible. The full allowed-tool basename list lives in
`internal/llvm/runner.go`; `tinybpf doctor` (`internal/doctor/doctor.go`)
checks each entry at runtime.

[^tinygo-patch]: Latest tested patch release: 0.40.1 (bundles LLVM 20.1.1).

## Platforms

| OS | Arch | Compile | Load |
|----|------|---------|------|
| Linux | amd64 | Yes | Yes |
| Linux | arm64 | Yes | Yes |
| macOS | arm64 | Yes | No (use QEMU VM) |

## Kernels

CO-RE relocations are exercised weekly via the `kernel-matrix` CI job using
the `rawtp-sched` example.

| Kernel |
|--------|
| 5.15 |
| 6.1 |
| 6.6 |
| 6.12 |
| 6.18 |

For current LTS EOL dates see the
[kernel.org releases page](https://kernel.org/category/releases.html).

CO-RE requires `CONFIG_DEBUG_INFO_BTF=y` (default on most distros since 5.4).
The same kernel-BTF requirement applies to kfuncs -- see the
[kfunc-task example](../examples/kfunc-task/).
