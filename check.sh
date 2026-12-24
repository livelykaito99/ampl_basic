#!/bin/sh
# すべてのサンプルと解答例を実行し、AMPL のエラーが出ないか確かめる
cd "$(dirname "$0")" || exit 1
fail=0
for f in examples/*/*.run exercises/answers/*.run; do
    out=$(cd "$(dirname "$f")" && ampl "$(basename "$f")" 2>&1)
    if [ $? -ne 0 ] || printf '%s' "$out" | grep -q -E 'syntax error|exit value|Unknown keyword|Cannot|Error'; then
        echo "NG  $f"; printf '%s\n' "$out"; fail=1
    else
        echo "OK  $f"
    fi
done
exit $fail
