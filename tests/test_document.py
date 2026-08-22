"""Build- and citation-integrity tests for byoc.pdf (protocol A1, B4).

These are slow (they run latexmk) and are skipped automatically when the
LaTeX toolchain is absent.
"""

import os
import re
import shutil
import subprocess
import unittest

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
OUT = os.path.join(
    os.environ.get("BUILD_TARGET_PREFIX", "/Users/thv/Claude/Projects"),
    "_buildoutput", "biz-byoc")
PDF = os.path.join(ROOT, "byoc.pdf")
LOG = os.path.join(OUT, "byoc.log")
BIB = os.path.join(ROOT, "byoc.bib")

HAVE_LATEX = shutil.which("latexmk") and shutil.which("biber") \
    and shutil.which("pdftotext")


def build():
    # -B forces the rebuild so OUT/byoc.log exists even when the
    # checked-in pdf is newer than the sources (T2: intermediates go
    # to _buildoutput/, the pdf is copied back by the Makefile).
    subprocess.run(["make", "-B", "pdf"],
                   cwd=ROOT, check=True, capture_output=True)


@unittest.skipUnless(HAVE_LATEX, "LaTeX toolchain not available")
class TestDocumentBuild(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        build()
        cls.log = open(LOG, errors="ignore").read()
        cls.text = subprocess.run(
            ["pdftotext", PDF, "-"], cwd=ROOT, capture_output=True,
            text=True).stdout

    def test_pdf_exists_and_named_after_repo(self):
        # protocol A5: the main pdf is named after the repo, not main.pdf
        self.assertTrue(os.path.exists(PDF))
        self.assertFalse(os.path.exists(os.path.join(ROOT, "main.pdf")))

    def test_no_undefined_references(self):
        self.assertNotIn("There were undefined references", self.log)
        self.assertNotIn("undefined on input line", self.log)

    def test_no_missing_citations(self):
        self.assertNotRegex(self.log, r"Citation '[^']+' on page")

    def test_no_double_question_marks_in_output(self):
        # unresolved \ref/\cite render as ?? in the text (protocol A1)
        self.assertNotIn("??", self.text)

    def test_no_never_cited_bib_entries(self):
        self.assertNotRegex(self.log, r"but no citation")

    def test_bibliography_rendered(self):
        self.assertIn("References", self.text)

    def test_backrefs_present(self):
        # protocol B3: entries link back to where they are cited
        self.assertRegex(self.text, r"(?i)cited on pages?")

    def test_local_copy_provenance_recorded(self):
        # protocol B2: local copies noted with a path; absences stated
        self.assertIn("Local copy: ../_refs/biz-byoc/", self.text)

    def test_local_copies_exist_on_disk(self):
        # every "Local copy: ../_refs/<file>" claim in the bib must be
        # real (the bib escapes the underscore for LaTeX: \_refs)
        bib = open(BIB).read()
        paths = re.findall(
            r"Local copy: (\.\./\\_refs/biz-byoc/[\w.\-]+)", bib)
        self.assertTrue(paths, "no local-copy claims found in byoc.bib")
        for path in paths:
            real = path.replace("\\_", "_")
            self.assertTrue(
                os.path.exists(os.path.join(ROOT, real)),
                "%s claimed in byoc.bib but missing on disk" % real)

    @staticmethod
    def all_tex():
        import glob
        chunks = [open(os.path.join(ROOT, "byoc.tex")).read()]
        for f in sorted(glob.glob(os.path.join(ROOT, "tex", "*.tex"))):
            chunks.append(open(f).read())
        return "\n".join(chunks)

    def test_every_cited_key_exists_in_bib_and_vice_versa(self):
        keys = set(re.findall(r"@\w+\{([^,]+),", open(BIB).read()))
        cited = set()
        for group in re.findall(
                r"\\(?:auto|text|paren|foot)?cite\w*(?:\[[^\]]*\])*\{([^}]+)\}",
                self.all_tex()):
            cited.update(k.strip() for k in group.split(","))
        self.assertTrue(cited, "no citations found in the tex sources")
        self.assertLessEqual(cited, keys,
                             "cited keys missing from byoc.bib: %s"
                             % sorted(cited - keys))
        self.assertLessEqual(keys, cited,
                             "bib entries never cited: %s"
                             % sorted(keys - cited))


@unittest.skipUnless(HAVE_LATEX, "LaTeX toolchain not available")
class TestBriefBuild(unittest.TestCase):
    """byoc-brief.pdf: the condensed two-page companion."""

    @classmethod
    def setUpClass(cls):
        subprocess.run(["make", "-B", "brief"],
                       cwd=ROOT, check=True, capture_output=True)
        cls.pdf = os.path.join(ROOT, "byoc-brief.pdf")
        cls.text = subprocess.run(
            ["pdftotext", cls.pdf, "-"], cwd=ROOT, capture_output=True,
            text=True).stdout

    def test_brief_is_two_pages(self):
        info = subprocess.run(["pdfinfo", self.pdf], capture_output=True,
                              text=True).stdout
        m = re.search(r"Pages:\s+(\d+)", info)
        self.assertIsNotNone(m)
        self.assertLessEqual(int(m.group(1)), 2,
                             "the brief must stay within two pages")

    def test_brief_has_no_unresolved_refs(self):
        self.assertNotIn("??", self.text)

    def test_brief_mentions_all_table_companies(self):
        for name in ["Qubole", "Databricks", "Snowflake", "WarpStream",
                     "MotherDuck", "Dremio", "ChaosSearch", "Varada"]:
            self.assertIn(name, self.text)


if __name__ == "__main__":
    unittest.main()
