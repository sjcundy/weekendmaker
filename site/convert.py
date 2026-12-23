#!/usr/bin/env python3
"""Turn a copy of the public articles into Hugo content. Never edits the articles.

Usage: python convert.py <article folder> <output folder>
       python convert.py <article folder> --check     (convert to a temp folder, then discard)

What it does to the copy:
  - README.md becomes the name Hugo expects (index.md, or _index.md for a list page)
  - the title comes from the first heading, and the category, year and summary from
    the project list in the main README
  - links between articles point at site pages, relative, so they work at any address
  - the photo caption line under a photo moves into the image title, for the theme
  - every heading gets the same #anchor GitHub gives it
Stops with a list of problems, and writes nothing, if a link, anchor, photo or file is
missing or a project isn't in the main README. Standard library only.
"""
import argparse
import json
import os
import posixpath
import re
import shutil
import sys
import tempfile
import tomllib
from pathlib import Path
from urllib.parse import quote, unquote

REPO = "https://github.com/sjcundy/weekendmaker"
MARKER = ".made-by-convert"
SKIP_DIRS = {".git", ".github"}
SITE_DIR = "site"  # this folder, when it sits beside the articles in the public repository
HERE = Path(__file__).resolve().parent
ARTICLES = HERE.parent if (HERE.parent / "README.md").is_file() else HERE.parent / "github" / "weekendmaker-public"
MOVED = HERE / "hugo" / "data" / "moved.toml"  # old addresses and where they go now
STATIC_NAMES = {"LICENSE": "LICENSE.txt", "LICENSE-MIT": "LICENSE-MIT.txt"}

FENCE = re.compile(r"^\s*(`{3,}|~{3,})")
HEADING = re.compile(r"^(#{1,6})\s+(.+?)\s*#*\s*$")
CODE = re.compile(r"(`+)(?!`)(.+?)(?<!`)\1(?!`)")
LINK = re.compile(
    r"(!?)\[((?:[^\[\]]|\[[^\[\]]*\](?:\([^()]*\))?)*)\]"
    r"\(\s*(<[^<>]*>|(?:[^\s()<>]|\([^\s()]*\))+)(\s+\"(?:[^\"\\]|\\.)*\")?\s*\)")
IMAGE_LINE = re.compile(r"^(\s*)!\[[^\]]*\]\([^\"]*\)\s*$")
CAPTION = re.compile(r"^\s*\*(?!\*)(.+?)(?<!\*)\*\s*$")
RAW_HTML = re.compile(r"</?[a-zA-Z][a-zA-Z0-9-]*(\s[^<>]*)?/?>")
REF_LINK = re.compile(r"^\s{0,3}\[[^\]]+\]:\s*\S")
LIST_ITEM = re.compile(r"^\s*[-*]\s+(.*)$")


class ConvertError(Exception):
    def __init__(self, problems):
        self.problems = problems
        super().__init__("\n".join(problems))


def plain(text):
    """Markdown inline text without its markup."""
    text = re.sub(r"!?\[([^\[\]]*)\]\([^()]*\)", r"\1", text)
    text = re.sub(r"[*`]", "", text)
    return re.sub(r"(?<!\w)_|_(?!\w)", "", text).strip()


def slug(text):
    """The #anchor GitHub makes for a heading."""
    text = re.sub(r"[^\w\- ]", "", plain(text).lower())
    return text.replace(" ", "-")


def blocks(lines):
    """Yield (line number, line, inside code block)."""
    fence = None
    for n, line in enumerate(lines, 1):
        m = FENCE.match(line)
        if fence:
            yield n, line, True
            if m and m.group(1)[0] == fence[0] and len(m.group(1)) >= len(fence):
                fence = None
        elif m:
            fence = m.group(1)
            yield n, line, True
        else:
            yield n, line, False


def anchors(lines):
    """{line number: anchor} for every heading, numbered like GitHub when repeated."""
    out, seen = {}, {}
    for n, line, code in blocks(lines):
        m = None if code else HEADING.match(line)
        if m:
            s = slug(m.group(2))
            k = seen.get(s, 0)
            seen[s] = k + 1
            out[n] = f"{s}-{k}" if k else s
    return out


def read_index(lines):
    """The project list in the main README: {slug: details}, plus section anchors."""
    projects, order, cat, sub, inside = {}, [], None, None, False
    for _, line, code in blocks(lines):
        if code:
            continue
        h = HEADING.match(line)
        if h:
            if len(h.group(1)) <= 2:
                inside, cat = slug(h.group(2)) == "projects", None
            elif len(h.group(1)) == 3 and inside:
                cat, sub = plain(h.group(2)), None
                order.append(cat)
            continue
        if not inside or not cat:
            continue
        b = re.match(r"^\*\*(.+?)\*\*\s*$", line)
        if b:
            sub = b.group(1)
        m = re.match(r"^\s*[-*]\s+\[([^\]]+)\]\(projects/([^/)]+)/README\.md\)\s*(.*)$", line)
        if m:
            note = plain(m.group(3)).lstrip(":,").strip()
            years = re.findall(r"\b(20\d\d)\b", note)
            projects[m.group(2)] = {
                "listTitle": m.group(1), "category": cat, "group": sub or "",
                "summary": re.sub(r"\s*\((?:20\d\d)(?: to 20\d\d)?\)\s*$", "", note),
                "year": int(years[-1]) if years else None, "weight": len(projects) + 1}
    return projects, order


def read_notes(lines, folder):
    """Section and one-line description of each page from the bench or tools index."""
    notes, section = {}, None
    for _, line, code in blocks(lines):
        h = HEADING.match(line)
        if h:
            section = plain(h.group(2)) if len(h.group(1)) == 2 else None
        m = LIST_ITEM.match(line)
        first = m and re.match(r"\[([^\]]+)\]\(([^)/#]+\.md)\)", m.group(1))
        if first and section and not code:
            text = plain(m.group(1))
            text = re.sub(r"^" + re.escape(plain(first.group(1))) + r"\s*[—:-]?\s*", "", text)
            notes[f"{folder}/{first.group(2)}"] = {
                "category": section, "summary": text[:1].upper() + text[1:], "weight": len(notes) + 1}
    return notes


class Site:
    def __init__(self, src, moved=None):
        self.src = Path(src).resolve()
        self.moved = tomllib.loads(Path(moved).read_text(encoding="utf-8")).get("page", []) if moved else []
        self.problems = []
        self.files, self.dirs = set(), {""}
        for root, dirs, names in os.walk(self.src):
            rel = Path(root).relative_to(self.src).as_posix()
            dirs[:] = sorted(d for d in dirs if d not in SKIP_DIRS and not (rel == "." and d == SITE_DIR))
            rel = "" if rel == "." else rel
            self.dirs.add(rel)
            self.files.update(posixpath.join(rel, n) for n in names)
        if "README.md" not in self.files:
            raise ConvertError([f"No README.md in {self.src}"])
        self.text = {f: (self.src / f).read_text(encoding="utf-8-sig").splitlines()
                     for f in sorted(self.files) if f.endswith(".md")}
        self.anchor = {f: anchors(t) for f, t in self.text.items()}
        self.projects, self.categories = read_index(self.text["README.md"])
        self.notes = {}
        for folder in ("bench", "tools"):
            self.notes.update(read_notes(self.text.get(f"{folder}/README.md", []), folder))
        self.check_index()

    def check_index(self):
        have = {f.split("/")[1] for f in self.text if re.fullmatch(r"projects/[^/]+/README\.md", f)}
        for s in sorted(have - set(self.projects)):
            self.problems.append(f"projects/{s}: not in the main README's project list, so it has no category")
        for s in sorted(set(self.projects) - have):
            self.problems.append(f"README.md: lists projects/{s}, which has no README.md")
        for f in sorted(self.text):
            if re.fullmatch(r"(bench|tools)/(?!README)[^/]+\.md", f) and f not in self.notes:
                self.problems.append(f"{f}: not in the {f.split('/')[0]} index")

    # Where things end up ------------------------------------------------------
    def url(self, f):
        """Site address of a source file, without the leading slash."""
        if f in self.text:
            if f == "README.md":
                return ""
            if posixpath.basename(f) == "README.md":
                return posixpath.dirname(f) + "/"
            folder, name = posixpath.split(f)
            return posixpath.join(folder, name[:-3].lower()) + "/"
        return STATIC_NAMES.get(f, f)

    def content_path(self, f):
        """Path of a source file in the Hugo folder."""
        m = re.fullmatch(r"projects/([^/]+)/(.+)", f)
        if f in self.text:
            if m and m.group(2) == "README.md":
                return f"content/projects/{m.group(1)}/index.md"
            if m:  # an extra page inside a project; Hugo wouldn't build it in place
                return f"content/project-notes/{m.group(1)}-{Path(f).stem.lower()}.md"
            if posixpath.basename(f) == "README.md":
                return f"content/{posixpath.dirname(f)}/_index.md"
            return f"content/{f.lower() if '/' not in f else f}"
        return f"content/{f}" if m else f"static/{self.url(f)}"

    # Links --------------------------------------------------------------------
    def target(self, link, f, where, page_url):
        """New address for one link, or the same one if it leaves the site."""
        own = re.match(re.escape(REPO) + r"/(?:blob|tree)/main/(.+)$", link)
        if own and own.group(1).split("/")[0] == SITE_DIR:  # the build files stay on GitHub
            return link
        if own:
            path, base = own.group(1), ""
        elif re.match(r"[a-zA-Z][a-zA-Z0-9+.-]*:|//", link):
            return link
        else:
            path, base = link, posixpath.dirname(f)
        path, _, frag = path.partition("#")
        path = unquote(path)
        dest = posixpath.normpath(posixpath.join(base, path)) if path else f
        dest = "" if dest == "." else dest
        if dest.startswith("..") or path.startswith("/"):
            self.problems.append(f"{where}: link goes outside the articles: {link}")
            return link
        if dest in self.dirs:
            if f"{dest}/README.md".lstrip("/") not in self.files:
                if frag:
                    self.problems.append(f"{where}: folder link with an anchor: {link}")
                return f"{REPO}/tree/main/{quote(dest)}"  # a website has no folder listing
            dest = f"{dest}/README.md".lstrip("/")
        if dest not in self.files:
            near = [x for x in self.files if x.lower() == dest.lower()]
            hint = f" (capital letters differ from {near[0]})" if near else ""
            self.problems.append(f"{where}: missing file: {link}{hint}")
            return link
        if frag and dest in self.text and unquote(frag) not in self.anchor[dest].values():
            self.problems.append(f"{where}: missing heading: {link}")
        to = self.url(dest)
        if dest == "README.md" and frag:  # the main README is split into two pages
            to = "licence/" if frag == "licence" else "projects/"
            frag = "" if frag in ("licence", "projects") else frag
        if not path and dest == f and f != "README.md":
            return "#" + frag
        rel = posixpath.relpath("/" + to, "/" + page_url) + ("/" if to.endswith("/") or not to else "")
        return quote(rel, safe="/-._~") + (f"#{frag}" if frag else "")

    def links(self, text, f, where, page_url):
        def one(m):
            bang, label, link, title = m.groups()
            if not bang:
                label = LINK.sub(one, label)
            return f"{bang}[{label}]({self.target(link.strip('<>'), f, where, page_url)}{title or ''})"
        return LINK.sub(one, text)

    def body(self, f, start=1, end=None, page_url=None):
        """Converted lines of a page. Returns (title, lines, first image, its alt)."""
        page_url = self.url(f) if page_url is None else page_url
        src, out = self.text[f], []
        title, cover = None, (None, None)
        for n, line, code in blocks(src):
            if n < start or (end and n >= end):
                continue
            where = f"{f}:{n}"
            if code:
                out.append(line)
                continue
            h = HEADING.match(line)
            if h and title is None and len(h.group(1)) == 1:
                title = plain(h.group(2))
                continue
            held = []
            text = CODE.sub(lambda m: held.append(m.group(0)) or f"\0{len(held) - 1}\0", line)
            if RAW_HTML.search(text):
                self.problems.append(f"{where}: HTML in the article, which Hugo drops")
            if REF_LINK.match(text):
                self.problems.append(f"{where}: reference-style link, which this script doesn't read")
            if "{{<" in line or "{{%" in line:
                self.problems.append(f"{where}: text that Hugo would run as a shortcode")
            text = self.links(text, f, where, page_url)
            if re.search(r"\]\((?!#|[^)\s]+(?:\s+\"[^\"]*\")?\))", text):
                self.problems.append(f"{where}: link this script can't read")
            cap = CAPTION.match(text)
            prev = next((i for i in range(len(out) - 1, -1, -1) if out[i].strip()), None)
            if cap and prev is not None and prev < len(out) - 1 and IMAGE_LINE.match(out[prev]):
                words = re.sub(r"\0(\d+)\0", lambda m: held[int(m.group(1))], cap.group(1))
                words = words.replace("\\", "\\\\").replace('"', '\\"')
                out[prev] = out[prev].rstrip()[:-1] + f' "{words}")'
                continue
            if h:
                text = f"{text.rstrip()} {{#{self.anchor[f][n]}}}"
            text = re.sub(r"\0(\d+)\0", lambda m: held[int(m.group(1))], text)
            pic = re.search(r"!\[([^\]]*)\]\(([^)\s]+)", text)
            if pic and not cover[0]:
                cover = (pic.group(2), pic.group(1))
            out.append(text)
        if title is None and start == 1:
            self.problems.append(f"{f}: no title heading")
        while out and not out[0].strip():
            out.pop(0)
        return title, out, cover

    def intro(self, anchor, page_url):
        """The plain paragraphs right under one heading of the main README."""
        ids, main = self.anchor["README.md"], self.text["README.md"]
        start = next((n for n, a in ids.items() if a == anchor), None)
        if not start:
            return []
        end = next((n for n in range(start + 1, len(main) + 1)
                    if n in ids or main[n - 1].lstrip().startswith(("|", "-", "*"))), len(main) + 1)
        return self.body("README.md", start + 1, end, page_url)[1]

    def forwards(self, pages):
        """A small page at each old address that opens the new one."""
        out, live = {}, {front.get("url", "/").strip("/") for front, _ in pages.values()}
        for m in self.moved:
            old, (new, _, frag) = m["from"].strip("/"), m["to"].partition("#")
            f = next((x for x in (f"{new}/README.md", f"{new}.md") if x in self.text), None)
            where = f"moved.toml: {old}"
            if old in live:
                self.problems.append(f"{where}: is still a page, or is listed twice")
            elif not f:
                self.problems.append(f"{where}: goes to a page that isn't there: {m['to']}")
            elif frag and frag not in self.anchor[f].values():
                self.problems.append(f"{where}: goes to a heading that isn't there: {m['to']}")
            else:
                to = posixpath.relpath("/" + self.url(f), "/" + old) + "/" + (f"#{frag}" if frag else "")
                title = next(front["title"] for front, _ in pages.values() if front.get("source") == f)
                out[f"content/moved/{old.replace('/', '-')}.md"] = ({
                    "title": f"{m['name']}: this page moved", "url": f"/{old}/", "layout": "moved", "to": to,
                    "toUrl": "/" + self.url(f), "toTitle": title, "description": f"This page is now part of: {title}",
                    "sitemap": {"disable": True}, "build": {"list": "never"}}, [])
            live.add(old)
        if out:
            out["content/moved/_index.md"] = (
                {"title": "Moved pages", "url": "/moved/", "build": {"render": "never", "list": "never"}}, [])
        return out

    # Writing ------------------------------------------------------------------
    def pages(self):
        """{content path: (front matter, lines)} for the whole site."""
        out = {}
        for f in self.text:
            if f == "README.md":
                continue
            title, lines, cover = self.body(f)
            front = {"title": title, "url": "/" + self.url(f), "source": f}
            parts = f.split("/")
            if parts[0] == "projects" and len(parts) > 1:
                info = self.projects.get(parts[1], {})
                if parts[-1] == "README.md":
                    front.update({k: v for k, v in info.items() if v not in (None, "")})
                    if cover[0]:
                        front.update(cover=unquote(cover[0]), coverAlt=cover[1])
                    front["files"] = sum(x.startswith(f"projects/{parts[1]}/files/") for x in self.files)
                else:
                    front["project"] = parts[1]
            front.update(self.notes.get(f, {}))
            out[self.content_path(f)] = (front, lines)
        main = self.text["README.md"]
        ids = self.anchor["README.md"]
        start = next((n for n, a in ids.items() if a == "licence"), None)
        if start:
            after = [n for n in ids if n > start and len(HEADING.match(main[n - 1]).group(1)) <= 2]
            _, lines, _ = self.body("README.md", start + 1, min(after) if after else None, "licence/")
            out["content/licence.md"] = ({"title": "Licence", "url": "/licence/", "source": "README.md"}, lines)
        else:
            self.problems.append("README.md: no Licence section")
        # Links in the rest of the main README still have to work on GitHub, so check them too.
        self.body("README.md", 1, start, "")
        intro = self.intro("projects", "projects/")
        out["content/projects/_index.md"] = (
            {"title": "Projects", "url": "/projects/", "categories_order": self.categories}, intro)
        first = next((x for x in main[1:] if x.strip()), "")
        home = {"title": "WeekendMaker", "tagline": plain(first)}
        workshop = [x for x in self.intro("bench-procedures-and-tools", "") if x.strip()]
        if workshop:
            home["workshop"] = workshop[0]
        out["content/_index.md"] = (home, [])
        if any(p.startswith("content/project-notes/") for p in out):  # no list page for the extra notes
            out["content/project-notes/_index.md"] = (
                {"title": "Project notes", "url": "/project-notes/", "build": {"render": "never", "list": "never"}}, [])
        out.update(self.forwards(out))
        return out

    def write(self, out):
        out = Path(out)
        pages = self.pages()
        copies = {self.content_path(f): f for f in self.files if f not in self.text}
        names = [p.lower() for p in list(pages) + list(copies)]
        self.problems += [f"two files would share one name: {p}" for p in sorted(set(names)) if names.count(p) > 1]
        if self.problems:
            raise ConvertError(self.problems)
        for path, (front, lines) in pages.items():
            dest = out / path
            dest.parent.mkdir(parents=True, exist_ok=True)
            head = "\n".join(f"{k}: {json.dumps(v, ensure_ascii=False)}" for k, v in front.items())
            dest.write_text(f"---\n{head}\n---\n\n" + "\n".join(lines).rstrip() + "\n", encoding="utf-8", newline="\n")
        for path, f in copies.items():
            dest = out / path
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(self.src / f, dest)
        (out / MARKER).write_text("Generated by site/convert.py. Safe to rebuild.\n", encoding="utf-8")
        self.verify(out, pages)
        return pages

    def verify(self, out, pages):
        """Read the finished pages back and follow every local link."""
        served = {front.get("url", "/").strip("/"): p for p, (front, _) in pages.items()}
        ids = {u: set(re.findall(r"\{#([^}]+)\}\s*$", (out / p).read_text(encoding="utf-8"), re.M))
               for u, p in served.items()}
        ids["projects"] = {slug(c) for c in self.categories}
        for u, p in served.items():
            lines = (out / p).read_text(encoding="utf-8").splitlines()
            for n, line, code in blocks(lines):
                found = [] if code else re.findall(r"\]\(([^)\s]+)", CODE.sub("", line))
                for link in found:
                    if re.match(r"[a-zA-Z][a-zA-Z0-9+.-]*:", link):
                        continue
                    path, _, frag = link.partition("#")
                    dest = posixpath.normpath(posixpath.join("/" + u, unquote(path))).strip("/")
                    ok = dest in served or (out / "content" / dest).is_file() or (out / "static" / dest).is_file()
                    if not ok or (frag and frag not in ids.get(dest, {frag})):
                        self.problems.append(f"{p}:{n}: broken after converting: {link}")
        if self.problems:
            raise ConvertError(self.problems)


def convert(src, out, moved=None):
    """Convert src into out. Nothing appears at out unless every page passes. moved is the list of old addresses."""
    src, out = Path(src).resolve(), Path(out).resolve()
    if out == src or src in out.parents or out in src.parents:
        raise ConvertError(["The output folder can't be inside or around the articles."])
    if out.exists() and any(out.iterdir()) and not (out / MARKER).is_file():
        raise ConvertError([f"{out} has files this script didn't make, so it was left alone."])
    site = Site(src, moved)
    with tempfile.TemporaryDirectory(prefix="wm-convert-") as tmp:
        work = Path(tmp) / "site"
        pages = site.write(work)
        if out.exists():
            shutil.rmtree(out)
        shutil.move(work, out)
    return pages


def main():
    ap = argparse.ArgumentParser(description="Turn a copy of the articles into Hugo content.")
    ap.add_argument("source")
    ap.add_argument("output", nargs="?")
    ap.add_argument("--check", action="store_true", help="check only, keep nothing")
    a = ap.parse_args()
    if not a.check and not a.output:
        ap.error("give an output folder, or --check")
    try:
        if a.check:
            with tempfile.TemporaryDirectory(prefix="wm-check-") as tmp:
                pages = Site(a.source, MOVED).write(Path(tmp) / "site")
        else:
            pages = convert(a.source, a.output, MOVED)
    except ConvertError as e:
        print(f"FAIL: {len(e.problems)} problem(s)")
        print("\n".join("  " + p for p in e.problems))
        return 1
    count = lambda p: sum(x.startswith(p) and not x.endswith("_index.md") for x in pages)
    print(f"PASS: {count('content/projects/')} projects, {count('content/project-notes/')} project notes, "
          f"{count('content/bench/')} bench guides, {count('content/tools/')} tools pages, {len(pages)} pages in all")
    return 0


if __name__ == "__main__":
    sys.exit(main())
