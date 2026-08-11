# byoc — project notes

Running log of decisions, open questions, and session notes. Newest entries at
the top within each section.

## Open questions

- Should a VirusTotal API key be provisioned so future ref pulls can be
  malware-scanned per protocol B1? (See deviations below.)
- Six references resisted automated retrieval (see deviations). Worth a
  manual browser-print pass someday?

## Decisions

- 2026-08-11 (user correction): The document no longer claims Google
  "introduced something genuinely new: analytics billed per query."
  Metered computing predates the cloud (1960s time-sharing bureaus
  billed per CPU-second; Amazon SimpleDB billed per database request
  from December 2007). What was novel in BigQuery's May 2012 GA was the
  specific meter — dollars per byte scanned, with nothing provisioned —
  and "pennies per query" is buyer arithmetic, not an official price
  sheet. Section 2 rewritten with three new sourced precedents
  (timesharing-wp, simpledb2007, simpledb-pricing).
- 2026-08-11: Document structure: 9 sections in three acts (origins of
  per-query pricing; Hadoop wave; Databricks/Snowflake poles; SQL-engine
  wave; BYOC renaissance; pricing pendulum; patterns), 4 figures (BYOC
  architecture, deployment spectrum, BigQuery/Athena price history,
  company lifelines) + roster table, 114 bib entries.
- 2026-08-11: References are archived as text-only PDFs (curl + pandoc,
  images/scripts stripped, provenance header) via tools/fetch_ref.sh
  driven by the tools/refs.tsv manifest; Wayback Machine used as
  fallback for bot-blocked sites; SEC filings fetched with a declared
  user agent per SEC fair-access policy.
- 2026-08-11: Single-source facts are stated as such in the text (e.g.,
  Qubole's reported ~$75M sale price; WarpStream's ~$220M maximum is
  derived from Confluent's 10-K exhibits, not a disclosed price).
  Research-agent premise errors caught and corrected: BigQuery launched
  at $35/TB (not $5); WarpStream was Greylock/Amplify-funded (not a16z);
  "BYOC is a trap" is Jack Vanlightly's line (not Materialize's);
  StarTree's investor is GGV (not GV); Redpanda's Series C was
  Lightspeed-led (not GV).
- 2026-08-11: "byoc" = Bring Your Own Cloud. The repo's deliverable is a
  learning document (`byoc.pdf` from `byoc.tex`) — a factual history of
  BYOC analytics startups with pennies-per-query/usage pricing.
- 2026-08-11: Followed the established sibling-repo pattern (fourier,
  pdfbib): top-level `<repo>.tex`/`<repo>.bib`, Makefile with pdf/test
  targets, tests/test_document.py integrity checks, refs/ for local
  copies, TeX intermediates gitignored, built PDF tracked in git.
- 2026-08-11: Repo initialized with README.md and NOTES.md as the starting
  structure; no remote configured yet.

## Protocol deviations

- B1 malware check: no VirusTotal API key available on this machine, so
  downloaded refs were not VT-scanned. Mitigations: sources are
  well-known primary domains (vendor blogs, major press, SEC, VLDB);
  HTML is converted to text-only PDFs (scripts and images stripped),
  which also removes most embedded-payload risk. Flagged as an open
  question.
- B1/B2: six references have no local copy (automated retrieval blocked
  even via the Wayback Machine): qubole-pricing, altiscale-vb2016,
  treasure-sdx2018, imply-polaris2022, imply-hybrid, imply-reddit.
  Their bib entries say so explicitly.

## Session log

### 2026-08-11

- Wrote all nine sections, four figures, roster table; built byoc.pdf
  (26 pp); all 10 integrity tests green (build, no ??, backrefs, local
  copies exist on disk, bib and citations mutually complete).
- Archived 108 of 114 references into refs/ (incl. Snowflake S-1 and
  10-K as text PDFs and Confluent's 10-K exhibit spreadsheet).
- Dropped pdfbib blind-write: 107 entries appended to
  ../pdfbib/data/incoming/byoc-refs.jsonl (protocol B6).
- Three research agents returned sourced facts (~200 URLs); premise
  corrections noted under Decisions.
- Defined the project, scaffolded build/tests, initialized git repo.
