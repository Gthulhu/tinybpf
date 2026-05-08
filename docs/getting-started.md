# Getting Started

For the build flow (scaffold -> build -> generate -> load) see the
[README quickstart](../README.md#quick-start). This page covers toolchain
installation only.

## Prerequisites

The canonical, version-tested prerequisites list lives in
[Support Matrix](support-matrix.md). At a minimum you need Go 1.24+,
TinyGo 0.40+, and LLVM 20+ (`llvm-link`, `opt`, `llc`); `llvm-ar` /
`llvm-objcopy` are required for archive and object inputs, and `pahole` is
required when building with `--btf`. System LLVM must be >= the major version
bundled with TinyGo (TinyGo 0.40.x bundles LLVM 20).

- **Linux**: full support -- compile and load BPF programs.
- **macOS**: compile only. Loading into the kernel requires Linux; use a QEMU
  VM (see [CONTRIBUTING.md#vm-workflow](../CONTRIBUTING.md#vm-workflow)).

## Install

### Automated

```bash
git clone https://github.com/kyleseneker/tinybpf.git
cd tinybpf
make setup    # installs Go, TinyGo, LLVM, and tools for your OS
make doctor   # verify everything is working
```

### CLI only

```bash
go install github.com/kyleseneker/tinybpf/cmd/tinybpf@latest
```

### Verify

```bash
tinybpf doctor
```

`doctor` resolves each LLVM tool, prints its path and version, and warns if
anything is missing or too old.
