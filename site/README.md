# The website

These files turn the articles in this repository into the WeekendMaker website. The articles themselves aren't changed.

| File | What it does |
| --- | --- |
| [build.py](build.py) | Builds the site into `site/public/` and checks it |
| [convert.py](convert.py) | Turns the articles into pages for Hugo |
| [check_site.py](check_site.py) | Checks every link, photo and description, and every article's words against the original |
| [test_convert.py](test_convert.py) | Tests for the converter |
| [hugo/](hugo/) | The page layouts, styles and settings |

## Build it

You need Python 3.12 or later, [Hugo](https://gohugo.io/) 0.173.0 and [Pagefind](https://pagefind.app/) 1.6.0.

```text
python site/build.py --serve
```

This builds the site and opens it on your own computer. The first build takes a few minutes, because it resizes the photos.

GitHub builds and checks the site after every change, using [site.yml](../.github/workflows/site.yml).

## Licence

The code is under the [MIT licence](../LICENSE-MIT). The WeekendMaker name and logo aren't part of it.
