#!/usr/bin/env bash
set -x
llc --version | head -3
CGO_ENABLED=0 go build -o tinybpf ./cmd/tinybpf
cd examples/qumun
KB=""; grep -q sched_ext_ops /sys/kernel/btf/vmlinux || echo "NO SCHED_EXT ON HOST"
for v in bpf bpfnew; do
  rm -rf /tmp/t-$v; mkdir -p /tmp/t-$v
  ../../tinybpf build --cpu v3 --tmpdir /tmp/t-$v ./$v > /tmp/t-$v.log 2>&1; echo "BUILD $v rc=$?"; tail -3 /tmp/t-$v.log
done
T=/tmp/t-bpf
try() { echo "=== $1"; shift; "$@" > /tmp/out.txt 2>&1; rc=$?; echo "rc=$rc"; [ $rc -ne 0 ] && grep -v "^ #\|^Stack\|PLEASE" /tmp/out.txt | head -8; }
try "llc O3 file" llc -march=bpf -mcpu=v3 -filetype=obj $T/03-optimized.ll -o /tmp/a.o
try "llc asm" llc -march=bpf -mcpu=v3 $T/03-optimized.ll -o /tmp/a.s
opt -strip-debug -S $T/03-optimized.ll -o /tmp/nodbg.ll
try "llc stripped debug" llc -march=bpf -mcpu=v3 -filetype=obj /tmp/nodbg.ll -o /tmp/b.o
try "llc transformed(02, unoptimized)" llc -march=bpf -mcpu=v3 -filetype=obj $T/02-transformed.ll -o /tmp/c.o
try "verify 03" opt -passes=verify -disable-output $T/03-optimized.ll
llvm-extract -func=main.cpuToDSQ -S $T/03-optimized.ll -o /tmp/one.ll
try "llc extracted cpuToDSQ" llc -march=bpf -mcpu=v3 -filetype=obj /tmp/one.ll -o /tmp/d.o
grep -v '#dbg_value\|#dbg_declare' /tmp/one.ll > /tmp/one-nodv.ll
try "llc extracted, no dbg records" llc -march=bpf -mcpu=v3 -filetype=obj /tmp/one-nodv.ll -o /tmp/e.o
sed -E 's/, !dbg ![0-9]+//' /tmp/one.ll > /tmp/one-noloc.ll
try "llc extracted, no !dbg locs" llc -march=bpf -mcpu=v3 -filetype=obj /tmp/one-noloc.ll -o /tmp/f.o
grep -v 'llvm.bpf.passthrough' /tmp/one.ll >/dev/null
echo "=== cpuToDSQ function"; sed -n '/define.*@main.cpuToDSQ/,/^}/p' /tmp/one.ll
echo "=== referenced metadata"
for id in $(sed -n '/define.*@main.cpuToDSQ/,/^}/p' /tmp/one.ll | grep -o '![0-9]\+' | sort -u | tr -d '!'); do grep -m1 "^!$id = " /tmp/one.ll; done | cut -c1-300 | head -60
echo "=== which functions crash (whole module)"
for f in $(grep -o 'define [^@]*@[^(]*' $T/03-optimized.ll | sed 's/.*@//' | tr -d '"' ); do
  llvm-extract -func="$f" -S $T/03-optimized.ll -o /tmp/x.ll 2>/dev/null || continue
  llc -march=bpf -mcpu=v3 -filetype=obj /tmp/x.ll -o /tmp/x.o >/dev/null 2>&1 || echo "CRASH: $f"
done
T=/tmp/t-bpfnew
try "NEW qumun llc 03" llc -march=bpf -mcpu=v3 -filetype=obj $T/03-optimized.ll -o /tmp/n.o
echo "=== gdb bt"
sudo apt-get install -y -qq gdb llvm-23-dbgsym >/dev/null 2>&1 || sudo apt-get install -y -qq gdb >/dev/null 2>&1
gdb -batch -ex run -ex bt --args llc -march=bpf -mcpu=v3 -filetype=obj /tmp/t-bpf/03-optimized.ll -o /tmp/g.o 2>&1 | grep -E "^#" | head -15
exit 0
