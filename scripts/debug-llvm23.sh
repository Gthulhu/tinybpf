#!/usr/bin/env bash
CGO_ENABLED=0 go build -o tinybpf ./cmd/tinybpf
cd examples/qumun
mkdir -p /tmp/t; ../../tinybpf build --cpu v3 --tmpdir /tmp/t ./bpf > /tmp/t.log 2>&1
M=/tmp/t/03-optimized.ll
ok() { if llc -march=bpf -mcpu=v3 -filetype=obj "$2" -o /tmp/o.o >/dev/null 2>&1; then echo "ok    $1"; else echo "CRASH $1"; fi; }
B=/tmp/rc.ll; llvm-extract -func=main.replaceCpumask -S $M -o $B
# keep only the crashing record
first=$(grep -n '#dbg_value' $B | head -1 | cut -d: -f1)
awk -v k="$first" '!(/#dbg_value/ && NR!=k)' $B > /tmp/base.ll
ok "base (one record)" /tmp/base.ll
sed -E 's/(name: "slot", )arg: 1, /\1/' /tmp/base.ll > /tmp/v.ll; ok "no arg: on slot" /tmp/v.ll
sed -E 's/@main.replaceCpumask\(ptr nonnull dereferenceable_or_null\(8\) %slot\)/@main.replaceCpumask(ptr %slot)/' /tmp/base.ll > /tmp/v.ll; ok "no param attrs" /tmp/v.ll
grep -n 'DISubroutineType' /tmp/base.ll | head -3
sp_type=$(grep -m1 'name: "main_replaceCpumask"' /tmp/base.ll | grep -o 'type: ![0-9]*' | grep -o '[0-9]*')
grep -m1 "^!$sp_type = " /tmp/base.ll
tl=$(grep -m1 "^!$sp_type = " /tmp/base.ll | grep -o 'types: ![0-9]*' | grep -o '[0-9]*'); grep -m1 "^!$tl = " /tmp/base.ll
for x in $(grep -m1 "^!$tl = " /tmp/base.ll | grep -o '![0-9]*' | tail -n +2 | tr -d '!'); do grep -m1 "^!$x = " /tmp/base.ll; done
# drop the subprogram's last (context) parameter type
python3 - "$tl" <<'PY'
import re,sys
tl=sys.argv[1]; s=open('/tmp/base.ll').read()
m=re.search(r'^!%s = !\{(.*)\}$'%tl, s, re.M)
parts=[p.strip() for p in m.group(1).split(',')]
s2=s.replace(m.group(0), '!%s = !{%s}'%(tl, ', '.join(parts[:-1])))
open('/tmp/v.ll','w').write(s2)
s3=s.replace(m.group(0), '!%s = !{%s}'%(tl, ', '.join(parts[:2])))
open('/tmp/v2.ll','w').write(s3)
PY
ok "subroutine type without last param" /tmp/v.ll
ok "subroutine type with only ret+first param" /tmp/v2.ll
sed -E 's/(name: "main_replaceCpumask", .*)retainedNodes: ![0-9]+/\1retainedNodes: !{}/' /tmp/base.ll > /tmp/v.ll; ok "empty retainedNodes" /tmp/v.ll
echo "======== FILE"; cat /tmp/base.ll
echo "======== pickIdleCPU header"; llvm-extract -func=main.pickIdleCPU -S $M -o /tmp/pk.ll; grep -m1 'define' /tmp/pk.ll; grep -m1 'name: "main_pickIdleCPU"' /tmp/pk.ll | cut -c1-300
exit 0
