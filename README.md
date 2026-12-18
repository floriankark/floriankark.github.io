# floriankark.github.io

A dense, Tufte-style personal research site: one long Home page full of
ideas, margin notes, figures and references, plus Publications (generated
from BibTeX) and Contact. Navigation happens through inline links; the top row
is just three small words.

Built with [Jekyll](https://jekyllrb.com) and
[tufte-css](https://github.com/edwardtufte/tufte-css) (MIT, see
`assets/css/TUFTE-CSS-LICENSE`) and styled after Tufte's *Beautiful Evidence*;
the fallback sans, Cabin, is under the SIL OFL (`assets/css/cabin/OFL.txt`), deployed by GitHub Actions.

## Put it online (once)

1. On GitHub: **Settings → Pages → Build and deployment → Source:
   "GitHub Actions"**. This is required: the custom margin-note tags and
   the BibTeX plugin don't run under the default Pages build.
2. Commit and push to `main`. The **Actions** tab shows the build; after about
   a minute the site is live.

From then on, every push to `main` rebuilds the site.

## Preview on your computer (optional)

Needs Ruby 3.x.

```sh
bundle install
bundle exec jekyll serve
# open http://localhost:4000
```

Or, without installing Ruby (macOS ships 2.6, which is too old), with Docker:

```sh
docker run --rm -it -p 4000:4000 -v "$PWD":/srv -w /srv ruby:3.3 \
  bash -c "bundle install && bundle exec jekyll serve --host 0.0.0.0"
```

## Where things live

| file | what |
|---|---|
| `index.md` | Home: research themes, teaching, quotes |
| `_examples/home-demo.md` | the original demo Home page with every Tufte element (idea log, figures, table, maths, reading list, talks); not published, copy from it |
| `publications.md` | intro text; the list itself comes from `_bibliography/papers.bib` |
| `contact.md` | contact page |
| `_posts/` | posts, one file each named `YYYY-MM-DD-slug.md`; listed on `posts.md` |
| `assets/img/` | your images |
| `assets/css/site.css` | the *Beautiful Evidence* look (typefaces, Okabe–Ito colours, spacing) on top of `tufte.css` |
| `_plugins/tufte.rb` | the sidenote / figure tags |
| `_layouts/bib.html` | how one publication entry looks |
| `WRITING.md` | **syntax cheat sheet**, keep it open while writing |
