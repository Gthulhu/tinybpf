#!/usr/bin/env bash
# Attaches xdp to the loopback interface, pings it, and checks that the map
# counts both the echo requests and the replies from 127.0.0.1, and that the
# program is detached on exit.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/xdp.log"
PINGS=3

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/xdp" ./cmd/xdp)

"${BUILD_DIR}/xdp" --object "${BUILD_DIR}/xdp.bpf.o" lo >"${LOG_FILE}" 2>&1 &
XDP_PID=$!
trap 'kill "${XDP_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- xdp output ---" >&2
  tail -20 "${LOG_FILE}" >&2
  exit 1
}

for _ in $(seq 1 100); do
  grep -q "Attached XDP program" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${XDP_PID}" 2>/dev/null || fail "xdp exited"
  sleep 0.1
done
ip link show dev lo | grep -q "xdp" || fail "no XDP program on lo"

# Each ping is an echo request and an echo reply, both from 127.0.0.1.
ping -c "${PINGS}" -i 0.2 -W 1 127.0.0.1 >/dev/null
sleep 1.5
kill "${XDP_PID}"
wait "${XDP_PID}" || fail "xdp exited with status $?"

count="$(grep -E '^\s+127\.0\.0\.1 => [0-9]+$' "${LOG_FILE}" | tail -1 | awk '{print $3}')"
[[ -n "${count}" ]] || fail "no count for 127.0.0.1"
(( count >= 2 * PINGS )) || fail "127.0.0.1 counted ${count} packets, want at least $((2 * PINGS))"
if ip link show dev lo | grep -q "xdp"; then
  fail "the XDP program is still attached to lo"
fi
echo "smoke passed: 127.0.0.1 => ${count} after ${PINGS} pings"
