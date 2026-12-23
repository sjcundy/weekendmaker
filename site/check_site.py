#!/usr/bin/env python3
"""Check the built site: every link, photo, download, title and word. Standard library only.

Usage: python check_site.py       (checks site/public; build.py runs it after every build)
"""
import html
import re
import sys
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urljoin, urlsplit

import convert

HERE = Path(__file__).resolve().parent
VOID = {"img", "br", "hr", "meta", "link", "input", "source"}
PRIVATE = re.compile(r"[\w.+-]+@[\w-]+\.[a-z]{2,}|[A-Z]:\\Users\\|/Users/", re.I)  # e-mail addresses and PC folders


class Page(HTMLParser):
    def __init__(self, text):
        super().__init__(convert_charrefs=True)
        self.links, self.loads, self.ids, self.imgs, self.meta = [], [], [], [], {}
        self.h1 = 0
        self.lang = self.title = self.moved = ""
        self.stack, self.words, self.heads = [], [], []
        self.feed(text)

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag not in VOID:
            self.stack.append((tag, a.get("class") or ""))
        if "id" in a:
            self.ids.append(a["id"])
        if tag == "html":
            self.lang = a.get("lang", "")
        if tag == "h1":
            self.h1 += 1
        if re.fullmatch("h[1-6]", tag):
            self.heads.append(int(tag[1]))
        if tag == "a" and "href" in a:
            self.links.append(a["href"])
        if tag == "form" and "action" in a:
            self.links.append(a["action"])
        if tag == "link" and a.get("rel") != "canonical":
            self.loads.append(a["href"])
        if tag == "link" and a.get("rel") == "canonical":
            self.meta["canonical"] = a["href"]
        if tag in ("script", "img", "iframe", "video", "source") and a.get("src"):
            self.loads.append(a["src"])
        if a.get("srcset"):
            self.loads += [x.split()[0] for x in a["srcset"].split(", ")]
        if tag == "img":
            self.imgs.append(a)
        if tag == "meta" and (a.get("http-equiv") or "").lower() == "refresh":
            self.moved = a["content"].partition("url=")[2]
        if tag == "meta":
            self.meta[a.get("name") or a.get("property")] = a.get("content")

    def handle_endtag(self, tag):
        while self.stack and self.stack.pop()[0] != tag:
            pass

    def handle_data(self, data):
        if self.stack and self.stack[-1][0] == "title":
            self.title += data
        if any(c.split()[:1] == ["text"] for _, c in self.stack) and not any(c == "size" for _, c in self.stack):
            self.words.append(data)


def tokens(text):
    return re.findall(r"\w+", text)


def article_words(md):
    """The words a reader should see from an article's Markdown."""
    out, fence = [], False
    for line in md.splitlines():
        if re.match(r"\s*```", line):
            fence = not fence
            continue
        if fence:
            out.append(line)
            continue
        if re.match(r"\s*\|[\s:|-]+\|\s*$", line):
            continue
        line = re.sub(r"^\s*\d+\.\s", "", line)
        line = re.sub(r"!\[[^\]]*\]\([^)]*\)", "", line)
        for _ in range(2):
            line = re.sub(r"\[((?:[^\[\]]|\[[^\]]*\])*)\]\((?:<[^>]*>|(?:[^\s()]|\([^\s()]*\))*)\)", r"\1", line)
        line = re.sub(r"<(https?:[^>]+)>", r"\1", line)
        out.append(re.sub(r"(?<!\w)_|_(?!\w)", "", line) if "`" not in line else line)
    return tokens(html.unescape("\n".join(out)))


def check(root, src, base):
    problems, root = [], Path(root)
    files = {p.relative_to(root).as_posix(): p for p in root.rglob("*") if p.is_file()}
    pages = {f: Page(p.read_text(encoding="utf-8")) for f, p in files.items() if f.endswith(".html")}
    where = {f: urljoin(base, re.sub(r"index\.html$", "", f)) for f in pages}
    seen, links, titles = set(), 0, {}

    def find(url):
        path = unquote(urlsplit(url).path)[len(urlsplit(base).path):]
        return path if path in files else (path.rstrip("/") + "/index.html").lstrip("/") if not path or path.endswith("/") else None

    for f, p in pages.items():
        say = lambda m, f=f: problems.append(f"{f}: {m}")
        for link in p.links + p.loads:
            url = urljoin(where[f], link)
            if not url.startswith(base):
                if link in p.loads:
                    say(f"loads from another site: {link}")
                elif not url.startswith(("https://", "http://")):
                    say(f"odd link: {link}")
                continue
            links += 1
            got, frag = find(url), unquote(urlsplit(url).fragment)
            if got not in files:
                say(f"broken: {link}")
            elif frag and got in pages and frag not in pages[got].ids:
                say(f"no such place on the page: {link}")
            seen.add(got)
        if re.search(r"&lt;/?(?:h\d|p|a|div|span|img)\b", files[f].read_text(encoding="utf-8")):
            say("code showing as text")
        if p.lang != "en-CA":
            say("language missing")
        if p.h1 != 1:
            say(f"{p.h1} main headings")
        if any(b - a > 1 for a, b in zip(p.heads, p.heads[1:])):
            say("skips a heading level")
        if len(p.ids) != len(set(p.ids)):
            say(f"same id twice: {sorted({i for i in p.ids if p.ids.count(i) > 1})[:4]}")
        for i in p.imgs:
            if "alt" not in i:
                say(f"photo without alt text: {i.get('src')}")
        if p.moved:  # an old address that forwards
            got = find(urljoin(where[f], p.moved))
            if p.moved not in p.links:
                say("forwards without a link to the new page")
            if got not in pages or pages[got].moved:
                say(f"forwards to something that isn't a page: {p.moved}")
            elif p.meta.get("canonical") != where[got]:
                say("names the wrong page as the current one")
        for k in ("description", "og:title", "og:description", "og:image", "og:image:alt"):
            if not p.meta.get(k):
                say(f"no {k}")
        if p.meta.get("og:image") and find(p.meta["og:image"]) not in files:
            say("link preview picture missing")
        titles.setdefault(p.title, []).append(f)
        if PRIVATE.search(files[f].read_text(encoding="utf-8")):
            say("private detail")
    problems += [f"same title: {v}" for v in titles.values() if len(v) > 1]
    for f, p in files.items():
        if p.suffix in (".css", ".js") and "pagefind/" not in f and re.search(r"https?://(?!www\.w3\.org)", p.read_text(encoding="utf-8")):
            problems.append(f"{f}: mentions another site")
    for need in ("404.html", "sitemap.xml", "robots.txt", "pagefind/pagefind.js", "search/index.html"):
        if need not in files:
            problems.append(f"missing {need}")
    listed = set(re.findall(r"<loc>([^<]+)</loc>", files["sitemap.xml"].read_text(encoding="utf-8"))) if "sitemap.xml" in files else set()
    want = {where[f] for f, p in pages.items() if f not in ("404.html", "search/index.html") and not p.moved}
    problems += [f"sitemap: {'missing' if u in want else 'extra'} {u}" for u in sorted(want ^ listed)]

    compared = 0
    if src and Path(src).is_dir():  # word for word against the articles
        for md in sorted(Path(src).rglob("*.md")):
            rel = md.relative_to(src).as_posix()
            if rel == "README.md" or rel.startswith((".git/", ".github/", "site/")):
                continue
            folder, _, name = rel.rpartition("/")
            out = "/".join(x for x in (folder, "" if name == "README.md" else name[:-3].lower(), "index.html") if x)
            text = re.sub(r"\A\s*# .*\n", "", md.read_text(encoding="utf-8-sig"))
            a, b = article_words(text), tokens(" ".join(pages[out].words)) if out in pages else []
            compared += 1
            if "".join(a) != "".join(b):
                n = next((k for k, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
                problems.append(f"{out}: words differ from the article near: {' '.join(a[max(0, n - 4):n + 6])} | {' '.join(b[max(0, n - 4):n + 6])}")
    size = sum(p.stat().st_size for p in files.values())
    moved = sum(bool(p.moved) for p in pages.values())
    return problems, f"{len(pages)} pages ({moved} of them forward), {links} local links, photos and files, {compared} pages compared word for word, {size / 1048576:.0f} MB"


def report(root, src, base):
    problems, text = check(root, src, base)
    print(f"{'FAIL' if problems else 'PASS'}: {text}")
    for p in problems[:40]:
        print("  " + p)
    if len(problems) > 40:
        print(f"  and {len(problems) - 40} more")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(report(HERE / "public", convert.ARTICLES, "https://weekendmaker.ca/"))
