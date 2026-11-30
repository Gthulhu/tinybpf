#!/usr/bin/env bash
# Checks the README's quick start: a project that runs tinybpf as a Go tool and
# that tinybpf init writes must build, generate its loader, compile, and run,
# reporting the pid of a known exec.
#
# Usage: sudo ./scripts/scaffold-smoke.sh
#
# The project uses this checkout of tinybpf, or with TINYBPF_VERSION set, that
# published version, as a user's would.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"

if [[ "${EUID}" -ne 0 ]]; then
  echo "scaffold smoke test needs root privileges" >&2
  exit 1
fi

WORK="$(mktemp -d)"
PROBE_PID=""
trap 'kill "${PROBE_PID}" >/dev/null 2>&1 || true; rm -rf "${WORK}"' EXIT

mkdir -p "${WORK}/my_probe"
cd "${WORK}/my_probe"
go mod init my_probe
if [[ -n "${TINYBPF_VERSION:-}" ]]; then
  go get -tool "github.com/kyleseneker/tinybpf/cmd/tinybpf@${TINYBPF_VERSION}"
else
  go mod edit -require=github.com/kyleseneker/tinybpf@v0.0.0 -replace="github.com/kyleseneker/tinybpf=${REPO_ROOT}" \
    -tool=github.com/kyleseneker/tinybpf/cmd/tinybpf
  go mod tidy
fi
go tool tinybpf version
go tool tinybpf init my_probe
make build
make generate
go mod tidy
go build -o my_probe .

LOG="${WORK}/my_probe.log"
./my_probe >"${LOG}" 2>&1 &
PROBE_PID=$!
for _ in $(seq 1 100); do
  grep -q "tracing execs" "${LOG}" 2>/dev/null && break
  kill -0 "${PROBE_PID}" 2>/dev/null || break
  sleep 0.1
done

# exec keeps the shell's pid. Some 7.0 kernels run sys_enter tracepoint programs only on CPU 0; see docs/troubleshooting.md.
PID_FILE="${WORK}/pid"
taskset -c 0 sh -c 'echo $$ > "$1"; exec /bin/true' sh "${PID_FILE}"
PID="$(cat "${PID_FILE}")"
sleep 1
kill "${PROBE_PID}"
wait "${PROBE_PID}" || true

if ! grep -qx "exec by pid ${PID}" "${LOG}"; then
  echo "scaffold smoke failed: no event for the exec of pid ${PID}" >&2
  sed -n '1,20p' "${LOG}" >&2
  exit 1
fi
echo "scaffold smoke passed: exec by pid ${PID}"
