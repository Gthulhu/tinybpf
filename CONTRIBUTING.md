# Contributing / Development

Notes for hacking on `tinybpf` itself.

## Conventions

The full set of project rules lives in [CLAUDE.md](CLAUDE.md). The most
contributor-facing ones:

- Run `make lint` before every `git push`.
- Use one-line conventional commits (`type(scope): subject`); no body
  paragraphs and no `Co-Authored-By` trailer.
- Transform passes are split into two error modes. Item-level passes
  (`replace-alloc`, `rewrite-helpers`, `core`, `map-btf`) are **collect-all**:
  accumulate every problem in one traversal. Structural passes
  (`module-rewrite`, `extract-programs`, `sections`, `finalize`) are
  **fail-fast**.
- Transforms must **fail loud on partial match**. If a pass recognizes *what*
  a construct is but cannot parse *how*, return an error -- do not silently
  skip it.
- The helper table in `internal/transform/bpfhelpers_gen.go` is generated.
  Hand-edits will be reverted by `.github/workflows/helper-table-update.yml`.
  The generator lives in `internal/transform/gen.go`.

## Setup

```bash
make setup     # installs Go, TinyGo, LLVM, golangci-lint, QEMU
make doctor    # verify the toolchain
```

macOS installs via Homebrew. Linux installs via apt (requires `sudo`).

## Running tests

```bash
make test      # unit tests
make check     # lint + tests
make cover     # tests with coverage
make bench     # transform benchmarks
```

Tests that require LLVM tools skip when the tools are not on `PATH`.

## VM workflow

E2E tests require a Linux kernel. On macOS, use a QEMU VM:

```bash
make vm        # create and boot Ubuntu 24.04 QEMU VM (wait ~60s for cloud-init)
make sync      # sync repo into the VM

# inside the VM:
cd ~/tinybpf
sudo make setup
sudo make e2e  # full TinyGo -> pipeline -> verifier -> attach validation
```

After local changes, re-run `make sync` and `make e2e` inside the VM.

## Makefile targets

Run `make help` for the full target list. See
[CLAUDE.md](CLAUDE.md#common-commands) for the canonical reference and
[docs/project-layout.md](docs/project-layout.md) for the package map.
