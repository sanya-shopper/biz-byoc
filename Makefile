# byoc — a factual history of BYOC analytics startups and per-query pricing.
#
#   make            build byoc.pdf
#   make test       build + document-integrity checks
#   make clean      remove build output
#
# Build output goes to the disposable tree (CLAUDE.md T2/T4). BUILD_TARGET_PREFIX
# comes from ~/.zshenv; the default keeps this working when it is unset, e.g. in
# a non-interactive shell or a clone elsewhere. The pdf is copied back into the
# repo because this is a learning repo whose point is the document (T9).

PY ?= python3
BUILD_TARGET_PREFIX ?= /Users/thv/Claude/Projects
OUT := $(BUILD_TARGET_PREFIX)/_buildoutput/biz-byoc

LATEXMK = latexmk -pdf -interaction=nonstopmode -halt-on-error -output-directory=$(OUT)

all: pdf brief

pdf: byoc.pdf

brief: byoc-brief.pdf

byoc-brief.pdf: byoc-brief.tex
	@mkdir -p $(OUT)
	$(LATEXMK) byoc-brief.tex
	cp $(OUT)/byoc-brief.pdf $@

byoc.pdf: byoc.tex byoc.bib
	@mkdir -p $(OUT)
	$(LATEXMK) byoc.tex
	cp $(OUT)/byoc.pdf $@

test:
	$(PY) -m unittest discover -s tests -v

clean:
	rm -rf $(OUT)

.PHONY: all pdf brief test clean
