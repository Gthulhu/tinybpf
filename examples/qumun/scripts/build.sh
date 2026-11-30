#!/usr/bin/env bash
# Build the qumun scheduler's BPF object, build/main.bpf.o.
#
# The scheduler calls sched_ext kfuncs, whose prototypes tinybpf copies from kernel BTF: the host's, or the one
# KERNEL_BTF names, such as a copy of a sched_ext kernel's /sys/kernel/btf/vmlinux. Without either, the build is
# skipped with exit status 77.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
REPO_ROOT="$(cd -- "${EXAMPLE_DIR}/../.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"

TINYBPF_BIN="${TINYBPF_BIN:-}"
CPU="${BPF_CPU:-v3}"
KERNEL_BTF="${KERNEL_BTF:-}"

if [[ -z "${KERNEL_BTF}" ]] && ! grep -q sched_ext_ops /sys/kernel/btf/vmlinux 2>/dev/null; then
  echo "skip: the host kernel has no sched_ext; set KERNEL_BTF to the BTF of a kernel that has it"
  exit 77
fi

mkdir -p "${BUILD_DIR}"

if [[ -z "${TINYBPF_BIN}" ]]; then
  TINYBPF_BIN="${BUILD_DIR}/tinybpf"
  echo "[1/2] build tinybpf -> ${TINYBPF_BIN}"
  (cd "${REPO_ROOT}" && go build -o "${TINYBPF_BIN}" ./cmd/tinybpf)
else
  echo "[1/2] using tinybpf -> ${TINYBPF_BIN}"
fi

echo "[2/2] tinybpf build -> ${BUILD_DIR}/main.bpf.o"
args=(--cpu "${CPU}" --verbose)
[[ -n "${KERNEL_BTF}" ]] && args+=(--kernel-btf "${KERNEL_BTF}")
(cd "${EXAMPLE_DIR}" && "${TINYBPF_BIN}" build "${args[@]}" ./bpf)

echo "built object: ${BUILD_DIR}/main.bpf.o"
