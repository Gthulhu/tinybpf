#!/usr/bin/env bash
# Check the object as qumun's loader uses it: libbpf opens it through a skeleton bpftool generates. Attaching it
# needs qumun's userspace scheduler, which dispatches the tasks the BPF half queues, so this does not attach it.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OBJ="$(cd -- "${SCRIPT_DIR}/.." && pwd)/build/main.bpf.o"
BPFTOOL="${BPFTOOL:-bpftool}"
if [[ $EUID -ne 0 ]] && command -v sudo >/dev/null; then BPFTOOL="sudo ${BPFTOOL}"; fi

skel="$(mktemp)"
trap 'rm -f "${skel}"' EXIT
${BPFTOOL} gen skeleton "${OBJ}" name main_bpf > "${skel}"
for want in 'struct main_bpf__rodata' 'usersched_pid;' '__SCX_DSQ_LOCAL_ON;' 'struct main_bpf__bss' 'nr_queued;' \
  'struct user_exit_info uei;' 'struct bpf_map \*goland;' 'struct bpf_program \*goland_init;' \
  'struct bpf_program \*rs_select_cpu;'; do
  grep -q "${want}" "${skel}" || { echo "FAIL: the skeleton has no ${want}"; exit 1; }
done
echo "libbpf opened ${OBJ}; its skeleton has qumun's maps, programs, and variables"
