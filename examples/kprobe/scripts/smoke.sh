#!/usr/bin/env bash
# Checks kprobe's trace pipe output for unlinks whose pid, filename, and result
# are known: one that succeeds and one that fails with ENOENT.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/kprobe.log"
TRACE_FILE="${BUILD_DIR}/trace_pipe.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
[[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/kprobe" ./cmd/kprobe)

"${BUILD_DIR}/kprobe" --object "${BUILD_DIR}/kprobe.bpf.o" >"${LOG_FILE}" 2>&1 &
KPROBE_PID=$!
cat "${TRACE_PIPE}" >"${TRACE_FILE}" &
CAT_PID=$!
trap 'kill "${KPROBE_PID}" "${CAT_PID}" >/dev/null 2>&1 || true' EXIT

for _ in $(seq 1 100); do
  grep -q "Successfully started" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${KPROBE_PID}" 2>/dev/null || break
  sleep 0.1
done

fail() {
  echo "smoke failed: $1" >&2
  echo "--- kprobe output ---" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  echo "--- trace pipe ---" >&2
  grep KPROBE "${TRACE_FILE}" | tail -20 >&2
  exit 1
}

# exec keeps the shell's pid, so the probes must report exactly these pids.
PID_FILE="$(mktemp)"
TARGET="$(mktemp)"
MISSING="${TARGET}.missing"
sh -c 'echo $$ > "$1"; exec unlink "$2"' sh "${PID_FILE}" "${TARGET}"
PID="$(cat "${PID_FILE}")"
sh -c 'echo $$ > "$1"; exec unlink "$2"' sh "${PID_FILE}" "${MISSING}" 2>/dev/null || true
MISSING_PID="$(cat "${PID_FILE}")"
sleep 1
kill "${KPROBE_PID}" "${CAT_PID}" 2>/dev/null || true
wait "${KPROBE_PID}" "${CAT_PID}" 2>/dev/null || true

grep -qF "KPROBE ENTRY pid = ${PID}, filename = ${TARGET}" "${TRACE_FILE}" || fail "no entry for the unlink of ${TARGET} by pid ${PID}"
grep -qE "KPROBE EXIT: pid = ${PID}, ret = 0$" "${TRACE_FILE}" || fail "no exit with ret 0 for pid ${PID}"
grep -qF "KPROBE ENTRY pid = ${MISSING_PID}, filename = ${MISSING}" "${TRACE_FILE}" || fail "no entry for the unlink of ${MISSING} by pid ${MISSING_PID}"
# do_unlinkat returns an int, and the kretprobe reads the whole return register as upstream's long ret does.
grep -qE "KPROBE EXIT: pid = ${MISSING_PID}, ret = (-2|4294967294)$" "${TRACE_FILE}" || fail "no exit with ENOENT for pid ${MISSING_PID}"
echo "smoke passed:"
grep -E "KPROBE (ENTRY|EXIT:) pid = (${PID}|${MISSING_PID})," "${TRACE_FILE}" | sed 's/.*bpf_trace_printk: /  /'
