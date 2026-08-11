# byoc

A brief, factual history of the "Bring Your Own Cloud" (BYOC) analytics
startups of roughly 2011–2026 — the companies that ran their compute in
the customer's own cloud account and charged pennies per query (or per
compute-unit): who founded and funded them, who their customers were,
what happened to them, and why the pricing and deployment models evolved
the way they did.

The deliverable is `byoc.pdf`, built from `byoc.tex`.

## Build

    make          # build byoc.pdf
    make test     # build + document-integrity checks (needs TeX Live,
                  # biber, poppler's pdftotext, Python 3)

## Layout

    byoc.tex, byoc.bib   document source and bibliography
    refs/                local copies of referenced works (see B-rules)
    tests/               build and citation-integrity tests
    NOTES.md             running decisions, open questions, session log
