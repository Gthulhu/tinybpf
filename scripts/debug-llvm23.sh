#!/usr/bin/env bash
llc --version | head -2
CGO_ENABLED=0 go build -o tinybpf ./cmd/tinybpf
cd examples/qumun
mkdir -p /tmp/t; ../../tinybpf build --cpu v3 --tmpdir /tmp/t ./bpf > /tmp/t.log 2>&1; echo "BUILD rc=$?"
M=/tmp/t/03-optimized.ll
t() { # name file
  llc -march=bpf -mcpu=v3 -filetype=obj "$2" -o /tmp/o.o > /tmp/out.txt 2>&1; rc=$?
  printf '%-60s rc=%s %s\n' "$1" "$rc" "$(grep -m1 -E 'LLVM ERROR|error:' /tmp/out.txt)"
}
for fn in main.replaceCpumask main.tryLookupTaskCtx; do
  B=/tmp/$fn.ll; llvm-extract -func=$fn -S $M -o $B
  t "$fn base" $B
  sed -E 's/, annotations: ![0-9]+//' $B > /tmp/a.ll; t "$fn no annotations" /tmp/a.ll
  sed -E 's/^declare !dbg ![0-9]+ /declare /' $B > /tmp/a.ll; t "$fn no kfunc decl dbg" /tmp/a.ll
  sed -E 's/, globals: ![0-9]+//' $B > /tmp/a.ll; t "$fn no CU globals" /tmp/a.ll
  sed -E 's/, !dbg ![0-9]+$//; s/(section "\.maps", align 8), !dbg ![0-9]+/\1/' $B > /tmp/a.ll; t "$fn no global !dbg" /tmp/a.ll
  grep -v '#dbg_value' $B > /tmp/a.ll; t "$fn no dbg_value" /tmp/a.ll
  sed -E 's/, retainedNodes: ![0-9]+//' $B > /tmp/a.ll; t "$fn no retainedNodes" /tmp/a.ll
  echo "--- $fn globals & declares"; grep -E '^@|^declare' $B | cut -c1-200
done
B=/tmp/main.replaceCpumask.ll
echo "--- replaceCpumask metadata with bpf_cpumask / subprograms"
grep -nE 'bpf_cpumask|DISubprogram|DICompileUnit' $B | cut -c1-260 | head -30
echo "--- module crash check per kfunc declare (whole module, strip each kfunc's dbg)"
for k in $(grep -oE '^declare !dbg ![0-9]+ [^@]*@[a-z_0-9]+' $M | grep -oE '@[a-z_0-9]+' | tr -d @); do
  sed -E "s/^declare !dbg ![0-9]+ (.*@$k\()/declare \1/" $M > /tmp/a.ll; llc -march=bpf -mcpu=v3 -filetype=obj /tmp/a.ll -o /tmp/o.o >/dev/null 2>&1 && echo "FIXED by stripping dbg of $k"
done
sed -E 's/^declare !dbg ![0-9]+ /declare /' $M > /tmp/a.ll; t "whole module, no kfunc decl dbg" /tmp/a.ll
sed -E 's/, annotations: ![0-9]+//' $M > /tmp/a.ll; t "whole module, no annotations" /tmp/a.ll
exit 0
