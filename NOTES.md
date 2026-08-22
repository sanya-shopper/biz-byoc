# byoc — project notes

Running log of decisions, open questions, and session notes. Newest entries at
the top within each section.

## Open questions

- Should a VirusTotal API key be provisioned so future ref pulls can be
  malware-scanned per protocol B1? (See deviations below.)
- Six references resisted automated retrieval (see deviations). Worth a
  manual browser-print pass someday?

## Decisions

- 2026-08-11 (user feedback round 3): (a) Added Dremio — BYOC execution
  plane in the customer's VPC per its docs; SAP agreed to acquire it
  May 2026 (verified from Dremio's newsroom; customers Shell, TD Bank,
  Michelin) — SAP's second acquisition in this history after Altiscale.
  Founding year unverifiable without search budget, so Dremio appears
  in the appendix with a dash and not in the lifelines chart.
  (b) Added an appendix reference table (company | founded | pricing at
  launch | pricing outcome | company outcome | notable customers),
  replacing the in-text roster table; company names link to verified
  LinkedIn company pages (15 verified; Altiscale/Cazena/Rockset/Varada/
  WarpStream pages could not be verified). (c) Wove in the
  user-supplied pricing dynamics (cold-start latency; heavy/light query
  adverse selection; procurement rejecting micro-invoicing) and the
  two-exits framing (capacity billing à la Firebolt's FBU S–XL engines,
  or acquisition by an incumbent), each anchored to existing citations.
  (d) Style pass toward business-press/academic register per user
  instruction (removed "said the quiet part", "Silicon Valley legend",
  "hit the wall", "exhibit A", "Door one/two", brains/muscle metaphor,
  etc.). (e) MotherDuck was already covered in depth (sec. 8); user
  query answered in chat.
- 2026-08-11 (user feedback round 2): (a) Trimmed the Hadoop-wave
  section ~35% and gave it an up-front payoff sentence. (b) Added
  ChaosSearch (bring-your-own-storage; ingest-volume + flat tenant-fee
  pricing, verified from its live pricing page) and Varada (acquired by
  Starburst June 2022, verified from Starburst's blog). (c) Added the
  explicit observation that almost no company ever literally priced per
  query — all sold abstract compute-unit-hours (QCUH/DBU/ACC/FBU/
  credits/SCU); only MotherDuck's Pulse (2024) is a true per-query
  price sheet. (d) Added the user's three failure dynamics (cold-start
  latency; heavy-query/light-query adverse selection; procurement
  rejecting variable micro-invoicing) and the "two doors out"
  (capacity billing, e.g. Firebolt's Snowflake-like S/M/L/XL engine
  credits; or acquisition by an incumbent — IBM/Ahana,
  Starburst/Varada, OpenAI/Rockset, Confluent/WarpStream). (e) Added
  the pre-cloud per-node license lineage, sourced to Cloudera's S-1
  ("term-based subscriptions... generally on a per node basis").
  (f) Founder names now link to LinkedIn where the profile could be
  verified (10 verified by fetching the public profile and matching
  name+company: Thusoo, Ghodsi, Zaharia, Borgman, Moghe, Mih, Borkar,
  Dageville, Farkash, Tigani). LinkedIn rate-limited further checks;
  unverifiable profiles are deliberately left unlinked rather than
  guessed. ChaosSearch founding year/founders and Varada founders/
  funding could not be verified without search budget — omitted.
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

### 2026-08-22

- Excellence pass: the refs → _refs top-level rename never actually
  landed in this repo's text files (commit 7a69cfc's message described
  it, but its diff only touched the pdfs and mangled a test name).
  byoc.bib's 118 "Local copy:" paths, README's layout, the tests'
  assertions, and tools/fetch_{ref,all}.sh now point at the real
  sibling tree ../_refs/biz-byoc/ (verified: all 118 claimed files
  exist there). The on-disk existence test had a second bug — its
  regex looked for ../refs/byoc/ (the pre-rename repo name), matched
  nothing, and passed vacuously; it now matches the real paths and
  fails if it finds none. Tests also build via make into
  _buildoutput/ instead of dropping intermediates in the repo tree.
  byoc.pdf rebuilt (13/13 tests green).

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

- 2026-08-12: reference PDFs (and the SEC pricing xlsx) relocated to
  the sibling `../refs/biz-byoc/` tree per the updated projects-wide
  B-rules (local use only; keeps the repo publishable without
  redistributing copyrighted works). Bib paths, tests, and README
  updated; refs/ purged from git history with filter-repo.
