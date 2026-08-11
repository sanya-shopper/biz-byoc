# byoc — a factual history of BYOC analytics startups and per-query pricing.
#
#   make            build byoc.pdf
#   make test       build + document-integrity checks
#   make clean      remove TeX intermediates

PY ?= python3

all: pdf

pdf: byoc.pdf

byoc.pdf: byoc.tex byoc.bib
	latexmk -pdf -interaction=nonstopmode -halt-on-error byoc.tex

test:
	$(PY) -m unittest discover -s tests -v

clean:
	latexmk -C byoc.tex 2>/dev/null || true

.PHONY: all pdf test clean
