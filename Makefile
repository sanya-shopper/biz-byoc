# byoc — a factual history of BYOC analytics startups and per-query pricing.
#
#   make            build byoc.pdf
#   make test       build + document-integrity checks
#   make clean      remove TeX intermediates

PY ?= python3

all: pdf brief

pdf: byoc.pdf

brief: byoc-brief.pdf

byoc-brief.pdf: byoc-brief.tex
	latexmk -pdf -interaction=nonstopmode -halt-on-error byoc-brief.tex

byoc.pdf: byoc.tex byoc.bib
	latexmk -pdf -interaction=nonstopmode -halt-on-error byoc.tex

test:
	$(PY) -m unittest discover -s tests -v

clean:
	latexmk -C byoc.tex 2>/dev/null || true
	latexmk -C byoc-brief.tex 2>/dev/null || true

.PHONY: all pdf brief test clean
