#!/usr/bin/env bash
# Checks fentry's trace pipe output for unlinks whose pid, filename, and result
# are known: one that succeeds and one that fails with ENOENT.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/fentry.log"
TRACE_FILE="${BUILD_DIR}/trace_pipe.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
[[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/fentry" ./cmd/fentry)

"${BUILD_DIR}/fentry" --object "${BUILD_DIR}/fentry.bpf.o" >"${LOG_FILE}" 2>&1 &
FENTRY_PID=$!
cat "${TRACE_PIPE}" >"${TRACE_FILE}" &
CAT_PID=$!
trap 'kill "${FENTRY_PID}" "${CAT_PID}" >/dev/null 2>&1 || true' EXIT

for _ in $(seq 1 100); do
  grep -q "Successfully started" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${FENTRY_PID}" 2>/dev/null || break
  sleep 0.1
done

fail() {
  echo "smoke failed: $1" >&2
  echo "--- fentry output ---" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  echo "--- trace pipe ---" >&2
  grep -E "fentry:|fexit:" "${TRACE_FILE}" | tail -20 >&2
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
kill "${FENTRY_PID}" "${CAT_PID}" 2>/dev/null || true
wait "${FENTRY_PID}" "${CAT_PID}" 2>/dev/null || true

grep -qF "fentry: pid = ${PID}, filename = ${TARGET}" "${TRACE_FILE}" || fail "no fentry line for the unlink of ${TARGET} by pid ${PID}"
grep -qF "fentry: pid = ${MISSING_PID}, filename = ${MISSING}" "${TRACE_FILE}" || fail "no fentry line for the unlink of ${MISSING} by pid ${MISSING_PID}"
# do_unlinkat releases the filename before it returns, so the filename at fexit may be stale, as in the C version.
grep -qE "fexit: pid = ${PID}, filename = .*, ret = 0$" "${TRACE_FILE}" || fail "no fexit line with ret 0 for pid ${PID}"
# do_unlinkat returns an int, and fexit receives the whole return register as upstream's long ret does.
grep -qE "fexit: pid = ${MISSING_PID}, filename = .*, ret = (-2|4294967294)$" "${TRACE_FILE}" || fail "no fexit line with ENOENT for pid ${MISSING_PID}"
echo "smoke passed:"
grep -E "(fentry|fexit): pid = (${PID}|${MISSING_PID})," "${TRACE_FILE}" | sed 's/.*bpf_trace_printk: /  /'
