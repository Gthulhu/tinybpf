#!/usr/bin/env bash
# Checks bootstrap's exec and exit events for processes whose pid, parent pid,
# filename, exit code, and lifetime are known, then the in-kernel duration filter.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/bootstrap.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/bootstrap" ./cmd/bootstrap)

TRACER_PID=""
trap 'kill "${TRACER_PID}" >/dev/null 2>&1 || true' EXIT

# start_bootstrap runs bootstrap with the given flags and waits until it has attached.
start_bootstrap() {
  "${BUILD_DIR}/bootstrap" --object "${BUILD_DIR}/bootstrap.bpf.o" "$@" >"${LOG_FILE}" 2>&1 &
  TRACER_PID=$!
  for _ in $(seq 1 100); do
    grep -q "EVENT" "${LOG_FILE}" 2>/dev/null && break
    kill -0 "${TRACER_PID}" 2>/dev/null || break
    sleep 0.1
  done
}

stop_bootstrap() {
  kill "${TRACER_PID}" && wait "${TRACER_PID}" 2>/dev/null || true
}

fail() {
  echo "smoke failed: $1" >&2
  echo "--- bootstrap output ---" >&2
  sed -n '1,40p' "${LOG_FILE}" >&2
  exit 1
}

start_bootstrap
# exec keeps the child shell's pid, and its parent is this script.
PID_FILE="$(mktemp)"
sh -c 'echo $$ > "$1"; exec /bin/sleep 0.3' sh "${PID_FILE}"
PID="$(cat "${PID_FILE}")"
sh -c 'echo $$ > "$1"; exit 3' sh "${PID_FILE}" || true
PID3="$(cat "${PID_FILE}")"
sleep 1
stop_bootstrap

grep -Eq "EXEC +sleep +${PID} +$$ +/bin/sleep$" "${LOG_FILE}" || fail "no EXEC line for pid ${PID}"
EXIT_LINE="$(grep -E "EXIT +sleep +${PID} +$$ +\[0\] \([0-9]+ms\)$" "${LOG_FILE}")" || fail "no EXIT [0] line for pid ${PID}"
DURATION="$(echo "${EXIT_LINE}" | sed -E 's/.*\(([0-9]+)ms\)$/\1/')"
(( DURATION >= 290 )) || fail "duration ${DURATION}ms for a 300ms sleep"
grep -Eq "EXIT +sh +${PID3} +$$ +\[3\]" "${LOG_FILE}" || fail "no EXIT [3] line for pid ${PID3}"
echo "smoke passed: ${EXIT_LINE}"

# The minimum duration is a global variable set before load and checked in the kernel.
start_bootstrap -d 500
sh -c 'echo $$ > "$1"; exec /bin/sleep 0.1' sh "${PID_FILE}"
SHORT="$(cat "${PID_FILE}")"
sh -c 'echo $$ > "$1"; exec /bin/sleep 0.7' sh "${PID_FILE}"
LONG="$(cat "${PID_FILE}")"
sleep 1
stop_bootstrap

grep -Eq " ${SHORT} " "${LOG_FILE}" && fail "process ${SHORT} (100ms) reported with -d 500"
grep -Eq "EXIT +sleep +${LONG} " "${LOG_FILE}" || fail "process ${LONG} (700ms) not reported with -d 500"
grep -q "EXEC" "${LOG_FILE}" && fail "EXEC events reported with -d 500"
echo "duration filter passed: $(grep -E "EXIT +sleep +${LONG} " "${LOG_FILE}")"
