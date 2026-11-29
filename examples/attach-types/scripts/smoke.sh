#!/usr/bin/env bash
# Runs attach-types, checks that it printed the verifier log of each of its six
# programs, execs /bin/true from a shell whose pid is known, and checks that
# each program reported that exec with its pid and path.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/attach-types.log"
PID_FILE="${BUILD_DIR}/exec.pid"
MESSAGES=(sys_execve kprobe_exec fentry_exec tp_execve tp_btf_exec raw_tp_exec)

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/attach-types" ./cmd/attach-types)

"${BUILD_DIR}/attach-types" --object "${BUILD_DIR}/attach-types.bpf.o" >"${LOG_FILE}" 2>&1 &
PROG_PID=$!
trap 'kill "${PROG_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- attach-types events ---" >&2
  grep -E '^[0-9]+ +[0-9]+ ' "${LOG_FILE}" | tail -20 >&2 || tail -20 "${LOG_FILE}" >&2
  exit 1
}

# Each program's verifier log ends with a "processed N insns" line; they are printed once all six are attached.
for _ in $(seq 1 100); do
  [[ "$(grep -c '^processed [0-9]* insns' "${LOG_FILE}")" -ge ${#MESSAGES[@]} ]] && break
  kill -0 "${PROG_PID}" 2>/dev/null || fail "attach-types exited"
  sleep 0.1
done
[[ "$(grep -c '^processed [0-9]* insns' "${LOG_FILE}")" -eq ${#MESSAGES[@]} ]] || fail "no verifier log for every program"

# Some 7.0 kernels run sys_enter tracepoint programs only on CPU 0 (LP#2170225).
taskset -c 0 sh -c 'echo $$ > "$1"; exec /bin/true' sh "${PID_FILE}"
pid="$(cat "${PID_FILE}")"
sleep 1
kill "${PROG_PID}"
wait "${PROG_PID}" || fail "attach-types exited with status $?"

for msg in "${MESSAGES[@]}"; do
  grep -Eq "^${pid} +0 +[^ ]+ +/bin/true +${msg}$" "${LOG_FILE}" || fail "no ${msg} event for pid ${pid} and /bin/true"
done
echo "smoke passed:"
grep -E "^${pid} " "${LOG_FILE}" | sed 's/^/  /'
