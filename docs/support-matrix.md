# Support Matrix

Tested versions for `tinybpf`. This page is the canonical prerequisites list; other docs link here.

## Toolchain

| Dependency | Versions | Required | Purpose |
|------------|----------|----------|---------|
| Go | 1.25.x, 1.26.x, 1.27.x | Yes | Build `tinybpf` and userspace loaders; TinyGo compiles against it |
| TinyGo | 0.40.x, 0.44.x [^tinygo-patch] | Yes | Compile Go to LLVM IR |
| `llvm-link` | 20, 21, 22, 23 | Yes | Link IR modules |
| `opt` | 20, 21, 22, 23 | Yes | Optimization pass pipeline |
| `llc` | 20, 21, 22, 23 | Yes | BPF code generation |
| `llvm-ar` | 20, 21, 22, 23 | For `.a` inputs | Expand archive inputs |
| `llvm-objcopy` | 20, 21, 22, 23 | For `.o` inputs and kfunc BTF augmentation | Extract embedded bitcode; rewrite `.BTF` section |
| `pahole` | recent | For `--btf` without debug info | Generate `.BTF` when `llc` did not emit one |
| `bpftool` | 7.4.0 | Optional | Verifier debugging on Linux; required for the project's e2e and CI workflows, not for end users |

Each TinyGo release accepts a fixed range of Go versions and emits IR for the
LLVM it bundles, and system LLVM must be at least that major version (older
LLVM cannot parse newer IR). The tested combinations are:

| TinyGo | Go | Bundled LLVM | System LLVM |
|--------|----|--------------|-------------|
| 0.44.x (recommended) | 1.25, 1.26, 1.27 | 22 | 22, 23 |
| 0.40.x | 1.25 | 20 | 20, 21, 22 |

"Tested" means the weekly `compat` workflow runs every combination above on
Linux amd64 and arm64: the full test suite, then every example built with
`tinybpf`, validated, and loaded through the running kernel's verifier with
`bpftool`. On macOS it builds and validates every example with Homebrew's
TinyGo and LLVM, without loading. TinyGo 0.41 through 0.43 are untested. TinyGo 0.40.x rejects Go 1.26 and
newer, so on a current Go install use TinyGo 0.44. `tinybpf doctor` reads the
installed TinyGo's bundled LLVM version and warns if system LLVM is older. The
full allowed-tool basename list lives in `internal/llvm/runner.go`.

[^tinygo-patch]: Tested patch releases: 0.40.1 (LLVM 20.1.1) and 0.44.0 (LLVM 22.1.4).

## Platforms

| OS | Arch | Compile | Load |
|----|------|---------|------|
| Linux | amd64 | Yes | Yes |
| Linux | arm64 | Yes | Yes |
| macOS | arm64 | Yes | No (use QEMU VM) |

## Kernels

The weekly `kernel-matrix` job boots each kernel below and runs the
`rawtp-sched` example, which exercises CO-RE relocations. The other examples
are verifier-loaded only on the GitHub runner's kernel (see Toolchain above),
so per-kernel coverage beyond `rawtp-sched` is untested.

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
