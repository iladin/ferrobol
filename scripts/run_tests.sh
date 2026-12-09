#!/usr/bin/env bash
# Regression runner: compile every *.cbl through both backends and diff
# the output against the saved references (*_vm.txt / *_nat2.txt).
# Missing references are created from the current output.
set -u
cd "$(dirname "$0")/.."
BIN=target/release/ferrobol.exe
if [ ! -f "$BIN" ]; then
  cargo build --release || exit 1
fi
TMP=target/testrun
mkdir -p "$TMP"
pass=0; fail=0; new=0
for f in *.cbl; do
  name="${f%.cbl}"
  # ---- VM backend ----
  "./$BIN" "$f" > "$TMP/${name}_vm.out" 2>&1
  if [ -f "${name}_vm.txt" ]; then
    if diff -q "$TMP/${name}_vm.out" "${name}_vm.txt" > /dev/null; then
      pass=$((pass+1))
    else
      echo "FAIL(vm): $name"; diff "${name}_vm.txt" "$TMP/${name}_vm.out" | head -6
      fail=$((fail+1))
    fi
  else
    cp "$TMP/${name}_vm.out" "${name}_vm.txt"
    echo "new reference saved: ${name}_vm.txt"
    new=$((new+1))
  fi
  # ---- native backend ----
  "./$BIN" "$f" --native > "$TMP/${name}_nat.out" 2>&1
  grep -v "^native:" "$TMP/${name}_nat.out" > "$TMP/${name}_nat.clean"
  ref="${name}_nat2.txt"
  [ -f "$ref" ] || ref="${name}_nat.txt"
  if [ -f "$ref" ]; then
    if diff -q "$TMP/${name}_nat.clean" "$ref" > /dev/null; then
      pass=$((pass+1))
    else
      echo "FAIL(native): $name"; diff "$ref" "$TMP/${name}_nat.clean" | head -6
      fail=$((fail+1))
    fi
  else
    cp "$TMP/${name}_nat.clean" "${name}_nat2.txt"
    echo "new reference saved: ${name}_nat2.txt"
    new=$((new+1))
  fi
done
echo "----"
echo "pass=$pass fail=$fail new_references=$new"
[ "$fail" -eq 0 ]