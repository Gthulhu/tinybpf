#!/usr/bin/env bash
CGO_ENABLED=0 go build -o tinybpf ./cmd/tinybpf
cd examples/qumun
mkdir -p /tmp/t; ../../tinybpf build --cpu v3 --tmpdir /tmp/t ./bpf > /tmp/t.log 2>&1
M=/tmp/t/03-optimized.ll
ok() { llc -march=bpf -mcpu=v3 -filetype=obj "$1" -o /tmp/o.o >/dev/null 2>&1; }
for fn in main.replaceCpumask main.tryLookupTaskCtx; do
  B=/tmp/$fn.ll; llvm-extract -func=$fn -S $M -o $B
  echo "=== $fn: keep only one #dbg_value line"
  n=0
  grep -n '#dbg_value' $B | cut -d: -f1 > /tmp/lines
  while read -r keep; do
    awk -v k="$keep" '!(/#dbg_value/ && NR!=k)' $B > /tmp/a.ll
    if ok /tmp/a.ll; then r=ok; else r=CRASH; fi
    echo "$r: $(sed -n "${keep}p" $B | sed 's/^ *//')"
  done < /tmp/lines
  echo "=== $fn: metadata of variables"
  for v in $(grep -o '#dbg_value([^!]*, ![0-9]*' $B | grep -o '![0-9]*$' | sort -u | tr -d '!'); do
    l=$(grep -m1 "^!$v = " $B); echo "$l" | cut -c1-200
    t=$(echo "$l" | grep -o 'type: ![0-9]*' | grep -o '[0-9]*'); [ -n "$t" ] && grep -m1 "^!$t = " $B | cut -c1-200
  done
done
# Hypothesis: a void pointer (baseType: null) variable
sed -E 's/(DW_TAG_pointer_type, )baseType: null, /\1/' /tmp/main.replaceCpumask.ll > /tmp/a.ll; if ok /tmp/a.ll; then echo "void* baseType removed: ok"; else echo "void* baseType removed: CRASH"; fi
exit 0
