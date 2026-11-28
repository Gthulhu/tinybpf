#!/usr/bin/env bash
# Checks uprobe's trace pipe output for the arguments and results of known
# calls, and that the traced Go process survives its return probes.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/uprobe.log"
TRACE_FILE="${BUILD_DIR}/trace_pipe.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
[[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/uprobe" ./cmd/uprobe)

cat "${TRACE_PIPE}" >"${TRACE_FILE}" &
CAT_PID=$!
"${BUILD_DIR}/uprobe" --object "${BUILD_DIR}/uprobe.bpf.o" >"${LOG_FILE}" 2>&1 &
UPROBE_PID=$!
trap 'kill "${UPROBE_PID}" "${CAT_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- uprobe output ---" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  echo "--- trace pipe ---" >&2
  grep uprobed "${TRACE_FILE}" | tail -20 >&2
  exit 1
}

# The command calls uprobedAdd(i, i+1) and uprobedSub(i*i, i) once a second from i = 0.
sleep 4
kill -0 "${UPROBE_PID}" 2>/dev/null || fail "the traced process exited"
kill "${UPROBE_PID}"
wait "${UPROBE_PID}" || fail "the traced process exited with status $?"
kill "${CAT_PID}" 2>/dev/null || true
wait "${CAT_PID}" 2>/dev/null || true

for line in \
  "uprobed_add ENTRY: a = 2, b = 3" \
  "uprobed_add EXIT: return = 5" \
  "uprobed_sub ENTRY: a = 4, b = 2" \
  "uprobed_sub EXIT: return = 2"; do
  grep -qF "${line}" "${TRACE_FILE}" || fail "no \"${line}\""
done
echo "smoke passed:"
grep -E "uprobed_(add|sub)" "${TRACE_FILE}" | sed 's/.*bpf_trace_printk: /  /' | head -8
