# byoc — project notes

Running log of decisions, open questions, and session notes. Newest entries at
the top within each section.

## Open questions

- (none currently)

## Decisions

- 2026-08-11: "byoc" = Bring Your Own Cloud. The repo's deliverable is a
  learning document (`byoc.pdf` from `byoc.tex`) — a factual history of
  BYOC analytics startups with pennies-per-query/usage pricing: who they
  were, funders, customers, outcomes, and why the model evolved.
- 2026-08-11: Followed the established sibling-repo pattern (fourier,
  pdfbib): top-level `<repo>.tex`/`<repo>.bib`, Makefile with pdf/test
  targets, tests/test_document.py integrity checks, refs/ for local
  copies, TeX intermediates gitignored, built PDF tracked in git.
- 2026-08-11: Repo initialized with README.md and NOTES.md as the starting
  structure; no remote configured yet.

## Protocol deviations

- B1 malware check: no VirusTotal API key available on this machine, so
  downloaded refs were not scanned via VirusTotal; mitigation was to pull
  only from well-known primary domains (vendor blogs, major press, archives).
  Ask: should a VT key be provisioned for future ref pulls?

## Session log

### 2026-08-11

- Defined the project (BYOC analytics history doc) from the user's brief.
- Spawned three research agents (Hadoop-era wave; Databricks/Snowflake and
  pricing origins; SQL-engine wave and BYOC renaissance), each required to
  attach source URLs to every fact.
- Scaffolded Makefile, tests/, refs/, .gitignore per sibling-repo pattern.
- Initialized git repository; created README.md and NOTES.md.
