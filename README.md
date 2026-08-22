# byoc

A brief, factual history of the "Bring Your Own Cloud" (BYOC) analytics
startups of roughly 2011–2026 — the companies that ran their compute in
the customer's own cloud account and charged pennies per query (or per
compute-unit): who founded and funded them, who their customers were,
what happened to them, and why the pricing and deployment models evolved
the way they did.

The main deliverable is `byoc.pdf` (built from `byoc.tex`);
`byoc-brief.pdf` is a condensed two-page companion: the company table
plus the market circumstances that forced the pivots.

## Build

    make          # build byoc.pdf and byoc-brief.pdf
    make test     # build + document-integrity checks (needs TeX Live,
                  # biber, poppler's pdftotext, Python 3)

## Layout

    byoc.tex, byoc.bib   document source and bibliography
    tex/                 section files and the roster table
    byoc-brief.tex       the two-page condensed companion
    ../_refs/biz-byoc/   local copies of referenced works (sibling refs
                         tree, local use only -- see B-rules)
    tools/               reference-fetching scripts and refs.tsv manifest
    tests/               build and citation-integrity tests
    NOTES.md             running decisions, open questions, session log
