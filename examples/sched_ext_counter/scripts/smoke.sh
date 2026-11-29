#!/usr/bin/env bash
# Runs sched_ext_counter and checks that the kernel reports its scheduler,
# counting, enabled while it runs and disabled after, and that its running
# operation counted tasks and read a pid.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/sched_ext_counter.log"
SCX=/sys/kernel/sched_ext

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

fail() {
  echo "smoke failed: $1" >&2
  echo "--- sched_ext_counter output ---" >&2
  tail -20 "${LOG_FILE}" >&2 || true
  exit 1
}

[[ -r "${SCX}/state" ]] || fail "the kernel ($(uname -r)) has no sched_ext: ${SCX}/state is missing"

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/sched_ext_counter" ./cmd/sched_ext_counter)

"${BUILD_DIR}/sched_ext_counter" --object "${BUILD_DIR}/sched_ext_counter.bpf.o" >"${LOG_FILE}" 2>&1 &
PROG_PID=$!
trap 'kill "${PROG_PID}" >/dev/null 2>&1 || true' EXIT

for _ in $(seq 1 100); do
  [[ "$(cat "${SCX}/state")" == "enabled" ]] && break
  kill -0 "${PROG_PID}" 2>/dev/null || fail "sched_ext_counter exited"
  sleep 0.1
done
[[ "$(cat "${SCX}/state")" == "enabled" ]] || fail "sched_ext state is $(cat "${SCX}/state"), want enabled"
ops="$(cat "${SCX}/root/ops")"
[[ "${ops}" == "counting" ]] || fail "the scheduler is ${ops}, want counting"
sleep 2.5

kill "${PROG_PID}"
wait "${PROG_PID}" || fail "sched_ext_counter exited with status $?"
for _ in $(seq 1 50); do
  [[ "$(cat "${SCX}/state")" == "disabled" ]] && break
  sleep 0.1
done
[[ "$(cat "${SCX}/state")" == "disabled" ]] || fail "sched_ext state is $(cat "${SCX}/state") after exit, want disabled"
line="$(grep -E '^tasks started running: [1-9][0-9]* \(last pid [1-9][0-9]*\)$' "${LOG_FILE}" | tail -1)"
[[ -n "${line}" ]] || fail "no count of running tasks with a pid"
echo "smoke passed: scheduler ${ops} was enabled while sched_ext_counter ran, and disabled after; ${line}"
