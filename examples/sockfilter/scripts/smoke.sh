#!/usr/bin/env bash
# Checks sockfilter's report of a UDP datagram between known loopback ports.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/sockfilter.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/sockfilter" ./cmd/sockfilter)

"${BUILD_DIR}/sockfilter" --object "${BUILD_DIR}/sockfilter.bpf.o" -i lo >"${LOG_FILE}" 2>&1 &
FILTER_PID=$!
trap 'kill "${FILTER_PID}" >/dev/null 2>&1 || true' EXIT

WANT=$'interface: lo\tprotocol: UDP\t127.0.0.1:40001(src) -> 127.0.0.1:40002(dst)'
# The command prints nothing until a packet arrives, so send until it reports one.
for _ in $(seq 1 50); do
  kill -0 "${FILTER_PID}" 2>/dev/null || break
  python3 -c 'import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.bind(("127.0.0.1", 40001))
s.sendto(b"tinybpf", ("127.0.0.1", 40002))'
  grep -qxF "${WANT}" "${LOG_FILE}" && break
  sleep 0.1
done
kill "${FILTER_PID}"
wait "${FILTER_PID}" || true

if ! grep -qxF "${WANT}" "${LOG_FILE}"; then
  echo "smoke failed: no report of the datagram from 127.0.0.1:40001 to 127.0.0.1:40002" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  exit 1
fi
echo "smoke passed: $(grep -m1 -xF "${WANT}" "${LOG_FILE}")"
