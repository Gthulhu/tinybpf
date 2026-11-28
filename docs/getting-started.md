# Toolchain Install

For the build flow (scaffold -> build -> generate -> load) see the
[README quickstart](../README.md#quick-start). This page covers toolchain
installation only.

## Prerequisites

The canonical, version-tested prerequisites list (including platform
support) lives in [Support Matrix](support-matrix.md). At a minimum you need
Go 1.26+, the latest TinyGo (0.44), and LLVM (`llvm-link`, `opt`, `llc`);
`llvm-ar` / `llvm-objcopy` are required for archive and object inputs, and
`pahole` is required when building with `--btf` on objects without debug info.
System LLVM must be >= the major version bundled with TinyGo (TinyGo 0.44.x
bundles LLVM 22).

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

A binary built this way reports its version as `(dev)` because the build
ldflags only fire under `make build`. Use `make build` (or build from a
release tag) to get an embedded version string.

### Verify

```bash
tinybpf doctor
```

`doctor` resolves each LLVM tool, prints its path and version, and warns if
anything is missing or too old.
