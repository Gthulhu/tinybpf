#!/usr/bin/env bash
# Checks that profile samples a busy Go process and symbolizes its user stack
# down to the function it spins in, and that kernel stacks are symbolized.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/profile.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/profile" ./cmd/profile && go build -o "${BUILD_DIR}/burn" ./cmd/burn)

# CI machines are VMs without a hardware PMU, so sample with the cpu-clock software event.
"${BUILD_DIR}/profile" --object "${BUILD_DIR}/profile.bpf.o" --sw-event -f 49 >"${LOG_FILE}" 2>&1 &
PROFILE_PID=$!
trap 'kill "${PROFILE_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- profile output ---" >&2
  grep -A12 "^COMM: burn" "${LOG_FILE}" | head -40 >&2 || sed -n '1,40p' "${LOG_FILE}" >&2
  exit 1
}

for _ in $(seq 1 100); do
  grep -q "^COMM: " "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${PROFILE_PID}" 2>/dev/null || fail "profile exited"
  sleep 0.1
done

"${BUILD_DIR}/burn" --for 3s >/dev/null &
BURN_PID=$!
wait "${BURN_PID}"
sleep 0.5
kill "${PROFILE_PID}"
wait "${PROFILE_PID}" || fail "profile exited with status $?"

# A sample interrupting user code has no kernel stack, so the two checks look at different samples.
awk -v pid="${BURN_PID}" '
  /^COMM: / { burn = index($0, "COMM: burn (pid=" pid ")") == 1; section = ""; next }
  /^Kernel:$/ { section = "kernel"; next }
  /^Userspace:$/ { section = "user"; next }
  burn && section == "user" && / main\.burnCPU @ 0x/ { user = 1 }
  section == "kernel" && / @ 0x/ { kernel = 1 }
  END { exit !(user && kernel) }' "${LOG_FILE}" ||
  fail "no sample of burn (pid ${BURN_PID}) with main.burnCPU in its user stack, or no symbolized kernel frame"
echo "smoke passed:"
grep -m1 -A8 "^COMM: burn (pid=${BURN_PID})" "${LOG_FILE}" | sed 's/^/  /'
grep -m1 -B1 -A6 "^Kernel:$" "${LOG_FILE}" | sed 's/^/  /'
