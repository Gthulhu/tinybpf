#!/usr/bin/env bash
# Runs minimal and checks the trace pipe for its lines: they must name its pid,
# which the loader sets before loading, and no other process's.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/minimal.log"
TRACE_FILE="${BUILD_DIR}/trace_pipe.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
[[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/minimal" ./cmd/minimal)

cat "${TRACE_PIPE}" >"${TRACE_FILE}" &
CAT_PID=$!
# Some 7.0 kernels run sys_enter tracepoint programs only on CPU 0 (LP#2170225).
taskset -c 0 "${BUILD_DIR}/minimal" --object "${BUILD_DIR}/minimal.bpf.o" >"${LOG_FILE}" 2>&1 &
PROG_PID=$!
trap 'kill "${PROG_PID}" "${CAT_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- minimal output ---" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  echo "--- trace pipe ---" >&2
  grep "BPF triggered" "${TRACE_FILE}" | tail -10 >&2
  exit 1
}

for _ in $(seq 1 100); do
  grep -q "Successfully started" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${PROG_PID}" 2>/dev/null || fail "minimal exited"
  sleep 0.1
done
# minimal writes a dot to stderr every second. The cat above writes the trace pipe to a file, and its writes, like
# every other process's, must not be printed.
sleep 3
kill "${PROG_PID}"
wait "${PROG_PID}" || fail "minimal exited with status $?"
kill "${CAT_PID}" 2>/dev/null || true
wait "${CAT_PID}" 2>/dev/null || true

grep -q "BPF triggered from PID ${PROG_PID}\.$" "${TRACE_FILE}" || fail "no line for minimal's pid ${PROG_PID}"
if grep "BPF triggered from PID" "${TRACE_FILE}" | grep -v "BPF triggered from PID ${PROG_PID}\.$"; then
  fail "lines for pids other than minimal's ${PROG_PID}"
fi
echo "smoke passed: $(grep -c "BPF triggered from PID ${PROG_PID}\.$" "${TRACE_FILE}") lines for pid ${PROG_PID}"
