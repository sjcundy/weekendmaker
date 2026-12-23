#!/usr/bin/env python3
"""Tests for convert.py. Run: python test_convert.py

The real articles are tested too.
"""
import hashlib
import json
import re
import tempfile
import unittest
from pathlib import Path

import convert as c

REAL = c.ARTICLES

README = """# WeekendMaker

[Cars](#cars) · [Bench](bench/README.md)

## Projects

Newest first. See the [bench guides](bench/README.md).

### Cars

**Toyota MR2**

- [MR2 belt](projects/belt/README.md): new belt at 200,300 km (2025 to 2026)

### Shop and home

- [Shelf](projects/shelf/README.md): a shelf, with a cut list (2022)

## Licence

See the [belt](projects/belt/README.md#fit-it--check) and [CC](LICENSE).
"""
BELT = """# Replacing a belt

Intro with `[not a link](nope.md)`.

![The old belt.](media/old%20belt.webp)

*May 1, 2026. The "old" belt, from the [shelf](../shelf/README.md).*

## Fit it & check

1. **Fit it.** See [the guide](../../bench/solder.md#set-up).

   ![New belt.](media/new.webp)

   *Fitted.*

2. Read [the same page](https://github.com/sjcundy/weekendmaker/blob/main/projects/shelf/README.md) and [Toyota](https://toyota.ca/).

```text
[code](missing.md) stays as it is
# not a heading
```

## Files

| File | What |
| --- | --- |
| [plan (v1).3mf](files/plan%20(v1).3mf) | Print |
| [All of them](files/) | Folder |
| [Notes](docs/Wiring.md) | Page |
"""


class Base(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.src, self.out = Path(self.tmp.name) / "src", Path(self.tmp.name) / "out"
        for name, text in {
            "README.md": README, "LICENSE": "x",
            "projects/belt/README.md": BELT, "projects/belt/media/old belt.webp": "a",
            "projects/belt/media/new.webp": "b", "projects/belt/files/plan (v1).3mf": "c",
            "projects/belt/docs/Wiring.md": "# Wiring\n\nBack to [the belt](../README.md) ![x](../media/new.webp)\n",
            "projects/shelf/README.md": "# Shelf\n\n## Files\n\n## Files\n\n[second](#files-1)\n",
            "bench/README.md": "# Bench\n\n## Electronics\n\n- [Soldering](solder.md) covers setup.\n",
            "bench/solder.md": "# Soldering\n\n## Set-up\n\n[All](README.md) [belt](../projects/belt/README.md)\n",
        }.items():
            self.put(name, text)

    def put(self, name, text):
        p = self.src / name
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text, encoding="utf-8")

    def run_it(self):
        c.convert(self.src, self.out)
        return (self.out / "content/projects/belt/index.md").read_text(encoding="utf-8")

    def problems(self):
        with self.assertRaises(c.ConvertError) as e:
            c.convert(self.src, self.out)
        self.assertFalse(self.out.exists(), "a failed run must leave nothing behind")
        return "\n".join(e.exception.problems)


class Converts(Base):
    def test_front_matter(self):
        head = self.run_it().split("---")[1]
        for want in ('title: "Replacing a belt"', 'category: "Cars"', 'group: "Toyota MR2"', "year: 2026",
                     'summary: "new belt at 200,300 km"', 'cover: "media/old belt.webp"', "files: 1"):
            self.assertIn(want, head)

    def test_links(self):
        t = self.run_it()
        self.assertIn("(../../bench/solder/#set-up)", t)
        self.assertIn("[the same page](../shelf/)", t)
        self.assertIn("(https://toyota.ca/)", t)
        self.assertIn("(docs/wiring/)", t)
        self.assertIn("(files/plan%20%28v1%29.3mf)", t)
        self.assertIn(f"({c.REPO}/tree/main/projects/belt/files)", t)

    def test_code_is_untouched(self):
        t = self.run_it()
        self.assertIn("`[not a link](nope.md)`", t)
        self.assertIn("[code](missing.md) stays as it is\n# not a heading\n", t)

    def test_title_leaves_body(self):
        self.assertNotIn("\n# Replacing", self.run_it())

    def test_captions(self):
        t = self.run_it()
        self.assertIn('(media/old%20belt.webp "May 1, 2026. The \\"old\\" belt, from the [shelf](../shelf/).")', t)
        self.assertIn('   ![New belt.](media/new.webp "Fitted.")', t)
        self.assertNotIn("*Fitted.*", t)

    def test_anchors(self):
        self.assertIn("## Fit it & check {#fit-it--check}", self.run_it())
        shelf = (self.out / "content/projects/shelf/index.md").read_text(encoding="utf-8")
        self.assertIn("## Files {#files-1}", shelf)

    def test_other_pages(self):
        self.run_it()
        note = (self.out / "content/project-notes/belt-wiring.md").read_text(encoding="utf-8")
        self.assertIn('url: "/projects/belt/docs/wiring/"', note)
        self.assertIn("[the belt](../../)", note)
        self.assertIn("(../../media/new.webp)", note)
        lic = (self.out / "content/licence.md").read_text(encoding="utf-8")
        self.assertIn("(../projects/belt/#fit-it--check)", lic)
        self.assertIn("(../LICENSE.txt)", lic)
        guide = (self.out / "content/bench/solder.md").read_text(encoding="utf-8")
        self.assertIn('summary: "Covers setup."', guide)
        self.assertIn("[All](../)", guide)

    def test_words_from_the_main_readme(self):
        self.run_it()
        listing = (self.out / "content/projects/_index.md").read_text(encoding="utf-8")
        self.assertIn("Newest first. See the [bench guides](../bench/).", listing)
        self.assertNotIn("Toyota", listing)
        notes = (self.out / "content/project-notes/_index.md").read_text(encoding="utf-8")
        self.assertIn('"render": "never"', notes)

    def test_source_is_unchanged(self):
        before = {p: p.read_bytes() for p in self.src.rglob("*") if p.is_file()}
        self.run_it()
        self.run_it()  # a second run replaces its own output
        self.assertEqual(before, {p: p.read_bytes() for p in self.src.rglob("*") if p.is_file()})


class Refuses(Base):
    def test_missing_file_and_photo(self):
        self.put("projects/shelf/README.md", "# S\n\n[a](files/no.3mf)\n\n![b](media/no.webp)\n")
        p = self.problems()
        self.assertIn("projects/shelf/README.md:3: missing file: files/no.3mf", p)
        self.assertIn("projects/shelf/README.md:5: missing file: media/no.webp", p)

    def test_missing_heading(self):
        self.put("projects/shelf/README.md", "# S\n\n[a](../belt/README.md#nope)\n")
        self.assertIn("missing heading", self.problems())

    def test_wrong_capitals(self):
        self.put("projects/shelf/README.md", "# S\n\n![a](../belt/media/New.webp)\n")
        self.assertIn("capital letters differ", self.problems())

    def test_broken_full_github_link(self):
        self.put("projects/shelf/README.md", f"# S\n\n[a]({c.REPO}/blob/main/projects/gone/README.md)\n")
        self.assertIn("missing file", self.problems())

    def test_unread_link_with_spaces(self):
        self.put("projects/shelf/README.md", "# S\n\n[a](files/two words.pdf)\n")
        self.assertIn("can't read", self.problems())

    def test_project_not_listed(self):
        self.put("projects/extra/README.md", "# E\n")
        self.assertIn("projects/extra: not in the main README", self.problems())

    def test_listed_project_missing(self):
        (self.src / "projects/shelf/README.md").unlink()
        self.assertIn("lists projects/shelf", self.problems())

    def test_no_title(self):
        self.put("projects/shelf/README.md", "Text\n")
        self.assertIn("no title", self.problems())

    def test_html_reference_link_and_shortcode(self):
        self.put("projects/shelf/README.md", "# S\n\n<img src='x'>\n\n[a]: files/x\n\n{{< x >}}\n")
        p = self.problems()
        for want in ("HTML in the article", "reference-style", "shortcode"):
            self.assertIn(want, p)

    def test_link_outside(self):
        self.put("projects/shelf/README.md", "# S\n\n[a](../../../secret.md)\n")
        self.assertIn("outside", self.problems())

    def test_never_overwrites_other_folders(self):
        self.out.mkdir()
        (self.out / "keep.txt").write_text("mine")
        with self.assertRaises(c.ConvertError):
            c.convert(self.src, self.out)
        self.assertEqual((self.out / "keep.txt").read_text(), "mine")
        with self.assertRaises(c.ConvertError):
            c.convert(self.src, self.src / "site")


@unittest.skipUnless((REAL / "README.md").is_file(), "public checkout not on this PC")
class Moved(Base):
    def go(self, text):
        self.put("../moved.toml", text)
        return c.convert(self.src, self.out, self.src / "../moved.toml")

    ENTRY = '[[page]]\nfrom = "projects/old"\nto = "projects/belt#fit-it--check"\nname = "Old belt"\n'

    def test_forwards_to_a_heading(self):
        front, _ = self.go(self.ENTRY)["content/moved/projects-old.md"]
        self.assertEqual(front["url"], "/projects/old/")
        self.assertEqual(front["to"], "../belt/#fit-it--check")
        self.assertEqual(front["toUrl"], "/projects/belt/")

    def test_nothing_moved(self):
        self.assertFalse([p for p in self.go("# none\n") if "moved" in p])

    def test_stops_on_a_bad_entry(self):
        for old, new, says in (("projects/belt#fit-it--check", "projects/nope", "isn't there"),
                               ("projects/belt#fit-it--check", "projects/belt#nope", "heading that isn't there"),
                               ("projects/old", "projects/shelf", "still a page")):
            with self.assertRaises(c.ConvertError) as e:
                self.go(self.ENTRY.replace(old, new))
            self.assertIn(says, "\n".join(e.exception.problems))
        with self.assertRaises(c.ConvertError):
            self.go(self.ENTRY * 2)


class RealArticles(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        cls.sums = cls.hashes()
        cls.out = Path(cls.tmp.name) / "out"
        cls.pages = c.convert(REAL, cls.out)

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    @staticmethod
    def hashes():
        return {p: hashlib.sha256(p.read_bytes()).hexdigest() for p in REAL.rglob("*")
                if p.is_file() and ".git" not in p.relative_to(REAL).parts}

    def count(self, folder):
        return len([p for p in REAL.glob(folder) if p.name != "README.md" or "projects" in folder])

    def test_every_article_guide_and_tool_page(self):
        def made(prefix):
            return len([p for p in self.pages if p.startswith(prefix) and not p.endswith("_index.md")])
        self.assertGreaterEqual(made("content/projects/"), 41)
        self.assertEqual(made("content/projects/"), self.count("projects/*/README.md"))
        self.assertEqual(made("content/bench/"), self.count("bench/*.md"))
        self.assertEqual(made("content/tools/"), self.count("tools/*.md"))

    def test_details(self):
        for path, (front, _) in self.pages.items():
            if re.fullmatch(r"content/projects/[^/]+/index\.md", path):
                for key in ("title", "category", "summary", "year"):
                    self.assertTrue(front.get(key), f"{path}: {key}")

    def test_no_words_lost(self):
        """Every word of every article is still on its page."""
        def words(t):
            t = re.sub(r"\]\([^()\s]*(\([^()]*\)[^()\s]*)*", "] ", t)
            return re.findall(r"\w+", re.sub(r"\{#[^}]+\}", "", t))
        for path, (front, lines) in self.pages.items():
            if front.get("source", "README.md") == "README.md":
                continue
            src = (REAL / front["source"]).read_text(encoding="utf-8-sig")
            src = re.sub(r"\A\s*# .*\n", "", src)
            self.assertEqual(words(src), words("\n".join(lines)), path)

    def test_front_matter_reads_back(self):
        for path in self.pages:
            head = (self.out / path).read_text(encoding="utf-8").split("\n---\n")[0].splitlines()[1:]
            for line in head:
                json.loads(line.split(": ", 1)[1])

    def test_articles_unchanged(self):
        self.assertEqual(self.sums, self.hashes())


if __name__ == "__main__":
    unittest.main()
