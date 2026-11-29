#!/usr/bin/env bash
# Checks that bpf() fails with EPERM while lsm runs and works again after it
# exits, and that the program reported the denial.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/lsm.log"
TRACE_FILE="${BUILD_DIR}/trace_pipe.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
[[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/lsm" ./cmd/lsm)

# bpf_errno prints the errno of a bpf(BPF_PROG_GET_NEXT_ID) call, or 0 when it succeeds.
bpf_errno() {
  python3 -c 'import ctypes, platform
nr = {"x86_64": 321, "aarch64": 280}[platform.machine()]
libc = ctypes.CDLL(None, use_errno=True)
attr = ctypes.create_string_buffer(128)
print(0 if libc.syscall(nr, 11, attr, 128) >= 0 else ctypes.get_errno())'
}

cat "${TRACE_PIPE}" >"${TRACE_FILE}" &
CAT_PID=$!
"${BUILD_DIR}/lsm" --object "${BUILD_DIR}/lsm.bpf.o" >"${LOG_FILE}" 2>&1 &
LSM_PID=$!
trap 'kill "${LSM_PID}" "${CAT_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- lsm output ---" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  exit 1
}

for _ in $(seq 1 100); do
  grep -q "Successfully started" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${LSM_PID}" 2>/dev/null || fail "lsm exited"
  sleep 0.1
done

DENIED="$(bpf_errno)"
kill "${LSM_PID}"
wait "${LSM_PID}" || fail "lsm exited with status $?"
AFTER="$(bpf_errno)"
sleep 0.5
kill "${CAT_PID}" 2>/dev/null || true
wait "${CAT_PID}" 2>/dev/null || true

[[ "${DENIED}" == 1 ]] || fail "bpf() while lsm ran returned errno ${DENIED}, want EPERM (1)"
[[ "${AFTER}" != 1 ]] || fail "bpf() still fails with EPERM after lsm exited"
grep -q "LSM: block bpf() worked" "${TRACE_FILE}" || fail "no denial in the trace pipe"
echo "smoke passed: bpf() failed with EPERM while lsm ran and returned errno ${AFTER} after"
