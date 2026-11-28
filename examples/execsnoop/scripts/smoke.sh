#!/usr/bin/env bash
# Checks execsnoop's output for a process whose pid, parent pid, and argv are known.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/execsnoop.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/execsnoop" ./cmd/execsnoop)
sysctl -qw kernel.bpf_stats_enabled=1 || true

"${BUILD_DIR}/execsnoop" --object "${BUILD_DIR}/execsnoop.bpf.o" >"${LOG_FILE}" 2>&1 &
TRACER_PID=$!
trap 'kill "${TRACER_PID}" >/dev/null 2>&1 || true' EXIT

for _ in $(seq 1 100); do
  grep -q "PCOMM" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${TRACER_PID}" 2>/dev/null || break
  sleep 0.1
done

# exec keeps the child shell's pid, and its parent is this script. Pinned to CPU 0
# because some stable 7.0 kernels (including GitHub's runners) only run syscall
# entry tracepoint programs on CPU 0; see docs/troubleshooting.md.
PID_FILE="$(mktemp)"
taskset -c 0 sh -c 'echo $$ > "$1"; exec /bin/echo tinybpf-smoke one two' sh "${PID_FILE}" >/dev/null
PID="$(cat "${PID_FILE}")"
sleep 1

WANT="echo +${PID} +$$ +0 /bin/echo tinybpf-smoke one two$"
if grep -Eq " ${WANT}" "${LOG_FILE}"; then
  echo "smoke passed: $(grep -E " ${WANT}" "${LOG_FILE}")"
  exit 0
fi

echo "smoke failed: no line matching '${WANT}'" >&2
echo "--- execsnoop output ---" >&2
sed -n '1,40p' "${LOG_FILE}" >&2
if command -v bpftool >/dev/null; then
  echo "--- diagnostics (nproc=$(nproc)) ---" >&2
  bpftool prog show 2>/dev/null | grep -A2 -E 'execve_(enter|exit)' >&2 || true
  bpftool map show 2>/dev/null | grep -A1 -E 'name (execs|events)' >&2 || true
  bpftool map dump name execs 2>/dev/null | grep -c key >&2 || true
  bpftool perf list 2>/dev/null | grep -E 'execve' >&2 || true
  runs() { bpftool prog show name "$1" 2>/dev/null | grep -o 'run_cnt [0-9]*' | awk '{print $2+0}'; }
  echo "--- runs per CPU for 10 pinned execs each ---" >&2
  for cpu in $(seq 0 $(($(nproc) - 1))); do
    e0=$(runs execve_enter); x0=$(runs execve_exit)
    for _ in $(seq 1 10); do taskset -c "${cpu}" /bin/true; done
    e1=$(runs execve_enter); x1=$(runs execve_exit)
    echo "cpu ${cpu}: enter +$(( ${e1:-0} - ${e0:-0} )) exit +$(( ${x1:-0} - ${x0:-0} ))" >&2
  done
fi
exit 1
