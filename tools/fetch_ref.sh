#!/bin/sh
# fetch_ref.sh <url> <../_refs/biz-byoc/name.pdf> "<title>"
# Pull a web reference and archive it as a clean text-only PDF in ../_refs/biz-byoc/
# (protocol B1/B1.5). If the URL is already a PDF, save it verbatim.
# Images and scripts are dropped: only readable text is kept, with a
# provenance header (URL + retrieval date). Exit nonzero on failure so
# the caller can record "no local copy".
set -e
URL="$1"; OUT="$2"; TITLE="$3"
UA="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0 Safari/537.36"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

curl -sSL --fail --max-time 60 -A "$UA" -o "$TMP/raw" "$URL"

if file "$TMP/raw" | grep -q "PDF document"; then
    cp "$TMP/raw" "$OUT"
    exit 0
fi

# HTML: strip to markdown text, drop images/links' cruft, wrap with header
pandoc "$TMP/raw" -f html -t markdown_strict-raw_html --wrap=none \
    2>/dev/null | sed -e 's/!\[[^]]*\]([^)]*)//g' > "$TMP/body.md"

# guard: page must have real content (not a bot-check shell)
if [ "$(wc -w < "$TMP/body.md")" -lt 150 ]; then
    echo "fetch_ref: $URL yielded too little text (bot check?)" >&2
    exit 1
fi

{
    printf '## Archival text-only copy\n\n'
    printf '**Title:** %s\n\n**Source:** <%s>\n\n**Retrieved:** %s\n\n' \
        "$TITLE" "$URL" "$(date +%Y-%m-%d)"
    printf 'Images, navigation and scripts were stripped; text only.\n\n---\n\n'
    cat "$TMP/body.md"
} > "$TMP/wrapped.md"

pandoc "$TMP/wrapped.md" -o "$OUT" --pdf-engine=pdflatex \
    -V geometry:margin=1in -V fontsize=10pt \
    --metadata title="$TITLE (archival copy)" 2>/dev/null \
  || pandoc "$TMP/wrapped.md" -o "$OUT" --pdf-engine=xelatex \
    -V geometry:margin=1in -V fontsize=10pt \
    --metadata title="$TITLE (archival copy)"
