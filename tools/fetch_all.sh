#!/bin/sh
# fetch_all.sh — archive every reference in tools/refs.tsv into the
# sibling ../_refs/biz-byoc/ tree as <key>.pdf, skipping ones already
# present. Prints OK/FAIL per key and a summary; exits 0 even with
# failures (bib notes record absences).
cd "$(dirname "$0")/.." || exit 1
mkdir -p ../_refs/biz-byoc
ok=0; fail=0; skip=0
while IFS="$(printf '\t')" read -r key url title; do
    [ -z "$key" ] && continue
    out="../_refs/biz-byoc/$key.pdf"
    if [ -s "$out" ]; then skip=$((skip+1)); continue; fi
    if ./tools/fetch_ref.sh "$url" "$out" "$title" 2>/dev/null; then
        echo "OK   $key"; ok=$((ok+1))
    else
        rm -f "$out"; echo "FAIL $key"; fail=$((fail+1))
    fi
done < tools/refs.tsv
echo "fetched $ok, failed $fail, already present $skip"
