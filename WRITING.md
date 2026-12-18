# Writing cheat sheet

Pages are Markdown (`index.md`, `publications.md`, `contact.md`). On top of
normal Markdown you get these Tufte elements. Text inside a tag can hold
anything: quotes, commas, **bold**, [links](https://example.org), `code`.

## Margin notes

```liquid
Some claim.{% sidenote %}Numbered note in the margin, with a [link](https://x.org).{% endsidenote %}

Some claim.{% marginnote %}Unnumbered note in the margin.{% endmarginnote %}
```

Put the tag **directly after the word** (no space), so the number sticks to it.
On phones, notes fold away behind the number or a ⊕ the reader can tap.

## References

Add the entry to `_bibliography/papers.bib`, then:

```liquid
as shown before{% citenote ha2018world %}.
```

This makes a numbered sidenote holding the formatted reference.
For papers by **other people**, add `keywords = {external}` to the entry so it
does not show up on your Publications page.

## Figures

Put images in `assets/img/` (SVG is sharpest, PNG/JPG work too).

```liquid
Text of a paragraph.{% marginfigure /assets/img/sketch.svg %}Caption in the margin.{% endmarginfigure %}

{% figure /assets/img/plot.svg %}**Figure 1.** Main-column figure; caption goes in the margin.{% endfigure %}

{% fullwidth /assets/img/wide.svg %}**Figure 2.** Spans text and margin.{% endfullwidth %}
```

- `marginfigure` goes **inside** a paragraph, like a sidenote.
- `figure` and `fullwidth` go on **their own line**, with an empty line
  before and after.

## Typography

```liquid
{% newthought %}The opening words{% endnewthought %} of a section, in small caps.

{% epigraph Author, *Source* %}A quote at the top of a section.{% endepigraph %}

<span class="date">Dec 2026</span> **Idea title.** A dated idea-log entry.
```

## Dense link lines (Schmidhuber style)

```html
<p class="dense">
<b>Contents:</b> <a href="#idea-log">Idea log</a> · <a href="#curiosity">Curiosity</a> · ...
</p>
```

Every `## Heading {#some-id}` becomes a jump target: link to it with
`[text](#some-id)` from anywhere on the page, or `[text](/#some-id)` from
another page.

## Maths

Needs `math: true` in the page's front matter (already on for Home).

```markdown
Inline: the reward $$r_t$$ is ...

$$
r_t = C(h_t, \theta_{t-1}) - C(h_t, \theta_t)
$$
```

## Tables

```markdown
<div class="table-wrapper" markdown="1">

| a | b |
|---|---|
| 1 | 2 |

</div>
```

## Publications

Edit `_bibliography/papers.bib`. Extra fields become links:
`pdf`, `arxiv`, `doi`, `code`, `project`, `slides`, `video`; plus
`thumbnail` (image in the margin), `note` (e.g. "Oral") and `abstract`
(fold-out). Your name is bolded via `bib_author_highlight` in `_config.yml`.

## A new top-row page?

Add it to `nav:` in `_config.yml`, and create the page with matching
`permalink:`. (You said you only want three, so it's set up that way.)

## Look and colours (Beautiful Evidence)

- **Typefaces:** body text and chapter heads (`##`) in ET Book (Tufte's
  Bembo); running head, page title, epigraphs, sidenotes, captions, tables and
  `###` heads in Gill Sans. Where Gill Sans isn't installed, the self-hosted
  Cabin (SIL OFL, `assets/css/cabin/`) stands in.
- **Colours** (Okabe–Ito only, set in `assets/css/site.css`): paper `#ffffff`,
  text `#000000`, running heads and letterspaced caps vermilion `#D55E00`,
  links blue `#0072B2`. No dark mode, as in the printed books.
- **Letterspaced caps** for any short label: `<span class="caps">Contents</span>`.
- **Paragraphs** after the first are indented, with no gap, as in the books.
  A page of short, list-like lines can turn that off with `indent: false` in its
  front matter (Contact does).

## Posts

Add a file `_posts/YYYY-MM-DD-slug.md` with just a title in the front matter:

```markdown
---
title: My post
---

Text, with sidenotes, citations and figures as on any other page.
```

It appears at `/posts/YYYY/slug/`, with its date under the title, and on the
Posts page (newest first).
